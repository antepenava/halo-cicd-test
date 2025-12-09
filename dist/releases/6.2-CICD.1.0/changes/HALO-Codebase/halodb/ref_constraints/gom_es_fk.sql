-- liquibase formatted sql
-- changeset HALODB:1764329631367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_es_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_es_fk.sql:null:24f613205f5bb73b88705fd32115904de87ad4f2:create

alter table halodb.gom_es
    add constraint gom_es_fk
        foreign key ( es_master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

