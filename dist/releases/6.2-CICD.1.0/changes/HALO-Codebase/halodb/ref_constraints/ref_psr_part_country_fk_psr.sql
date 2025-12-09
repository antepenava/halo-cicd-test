-- liquibase formatted sql
-- changeset HALODB:1764329637921 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_psr_part_country_fk_psr.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_psr_part_country_fk_psr.sql:null:4f0195be1c0111b21a1f6758ef28c15ad61d6ffc:create

alter table halodb.mir_psr_participating_country
    add constraint ref_psr_part_country_fk_psr
        foreign key ( mir_psr_id )
            references halodb.mir_psr ( mir_psr_id )
        enable;

