-- liquibase formatted sql
-- changeset HALODB:1764329632564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_risk_x_rmm_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_risk_x_rmm_fk.sql:null:6be3d715a05f2dcf3a4c8bcd9ca3999eee1fc164:create

alter table halodb.gom_risk_x_rmm
    add constraint gom_risk_x_rmm_fk
        foreign key ( rxr_riskid,
                      risk_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

