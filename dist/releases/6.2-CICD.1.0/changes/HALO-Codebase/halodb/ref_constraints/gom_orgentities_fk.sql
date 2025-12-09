-- liquibase formatted sql
-- changeset HALODB:1764329631771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_orgentities_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_orgentities_fk.sql:null:3dcb5d0fa102308ecb652bfa39277b75cecf6f10:create

alter table halodb.gom_orgentities
    add constraint gom_orgentities_fk
        foreign key ( orgentities_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
            enable novalidate;

