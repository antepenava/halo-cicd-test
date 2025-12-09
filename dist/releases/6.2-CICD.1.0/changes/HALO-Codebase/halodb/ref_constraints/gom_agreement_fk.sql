-- liquibase formatted sql
-- changeset HALODB:1764329630799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_agreement_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_agreement_fk.sql:null:b94d4d713952d5f360afde5bf99e577593fed0a0:create

alter table halodb.gom_agreements
    add constraint gom_agreement_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

