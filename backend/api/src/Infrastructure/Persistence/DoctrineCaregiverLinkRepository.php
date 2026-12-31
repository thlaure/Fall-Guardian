<?php

declare(strict_types=1);

namespace App\Infrastructure\Persistence;

use App\Domain\Caregiver\Port\CaregiverLinkRepositoryInterface;
use App\Entity\CaregiverLink;
use App\Entity\Device;
use App\Enum\CaregiverLinkStatus;
use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\Persistence\ManagerRegistry;
use InvalidArgumentException;
use SortDirection;
use Symfony\Component\Uid\Uuid;

/**
 * @extends ServiceEntityRepository<CaregiverLink>
 */
final class DoctrineCaregiverLinkRepository extends ServiceEntityRepository implements CaregiverLinkRepositoryInterface
{
    public function __construct(ManagerRegistry $registry)
    {
        parent::__construct($registry, CaregiverLink::class);
    }

    /** @return list<CaregiverLink> */
    public function findActiveByProtectedDevice(Device $protectedDevice): array
    {
        /** @var list<CaregiverLink> $result */
        $result = $this->createQueryBuilder('link')
            ->join('link.protectedDevice', 'protectedDevice')
            ->addSelect('CASE WHEN link.caregiverName IS NULL THEN 1 ELSE 0 END AS HIDDEN missingName')
            ->andWhere('protectedDevice.protectedPerson = :protectedPerson')
            ->andWhere('link.status = :status')
            ->setParameter('protectedPerson', $protectedDevice->getProtectedPerson())
            ->setParameter('status', CaregiverLinkStatus::Active)
            ->addOrderBy('missingName', SortDirection::Ascending)
            ->addOrderBy('link.updatedAt', SortDirection::Descending)
            ->addOrderBy('link.createdAt', SortDirection::Descending)
            ->getQuery()
            ->getResult();

        return $result;
    }

    public function findActiveByIdAndProtectedDevice(string $id, Device $protectedDevice): ?CaregiverLink
    {
        try {
            $uuid = Uuid::fromString($id);
        } catch (InvalidArgumentException) {
            return null;
        }

        /** @var CaregiverLink|null $result */
        $result = $this->createQueryBuilder('link')
            ->join('link.protectedDevice', 'protectedDevice')
            ->andWhere('link.id = :id')
            ->andWhere('protectedDevice.protectedPerson = :protectedPerson')
            ->andWhere('link.status = :status')
            ->setParameter('id', $uuid, 'uuid')
            ->setParameter('protectedPerson', $protectedDevice->getProtectedPerson())
            ->setParameter('status', CaregiverLinkStatus::Active)
            ->getQuery()
            ->getOneOrNullResult();

        return $result;
    }

    public function findActiveByIdAndCaregiverDevice(string $id, Device $caregiverDevice): ?CaregiverLink
    {
        try {
            $uuid = Uuid::fromString($id);
        } catch (InvalidArgumentException) {
            return null;
        }

        /** @var CaregiverLink|null $result */
        $result = $this->createQueryBuilder('link')
            ->andWhere('link.id = :id')
            ->andWhere('link.caregiverDevice = :caregiverDevice')
            ->andWhere('link.status = :status')
            ->setParameter('id', $uuid, 'uuid')
            ->setParameter('caregiverDevice', $caregiverDevice)
            ->setParameter('status', CaregiverLinkStatus::Active)
            ->getQuery()
            ->getOneOrNullResult();

        return $result;
    }

    public function findExistingPair(Device $protectedDevice, Device $caregiverDevice): ?CaregiverLink
    {
        /** @var CaregiverLink|null $link */
        $link = $this->createQueryBuilder('link')
            ->join('link.protectedDevice', 'protectedDevice')
            ->andWhere('protectedDevice.protectedPerson = :protectedPerson')
            ->andWhere('link.caregiverDevice = :caregiver')
            ->setParameter('protectedPerson', $protectedDevice->getProtectedPerson())
            ->setParameter('caregiver', $caregiverDevice)
            ->getQuery()
            ->getOneOrNullResult();

        return $link;
    }

    /** @return list<CaregiverLink> */
    public function findByCaregiverDevice(Device $caregiverDevice): array
    {
        /** @var list<CaregiverLink> $result */
        $result = $this->createQueryBuilder('link')
            ->addSelect('CASE WHEN link.protectedPersonName IS NULL THEN 1 ELSE 0 END AS HIDDEN missingName')
            ->andWhere('link.caregiverDevice = :device')
            ->andWhere('link.status = :status')
            ->setParameter('device', $caregiverDevice)
            ->setParameter('status', CaregiverLinkStatus::Active)
            ->addOrderBy('missingName', SortDirection::Ascending)
            ->addOrderBy('link.updatedAt', SortDirection::Descending)
            ->addOrderBy('link.createdAt', SortDirection::Descending)
            ->getQuery()
            ->getResult();

        return $result;
    }

    public function save(CaregiverLink $link): void
    {
        $this->getEntityManager()->persist($link);
        $this->getEntityManager()->flush();
    }
}
