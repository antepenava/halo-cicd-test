-- liquibase formatted sql
-- changeset HALODB:1764329632626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_risk_x_rmm_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_risk_x_rmm_fk2.sql:null:14a99a67a9ddeabd2b3b883007d4821353759c0d:create

alter table halodb.gom_risk_x_rmm
    add constraint gom_risk_x_rmm_fk2
        foreign key ( rxr_rmmid,
                      rmm_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

