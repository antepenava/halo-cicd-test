-- liquibase formatted sql
-- changeset HALODB:1764329633091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rms_x_risk_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rms_x_risk_fk2.sql:null:e4136abe64901fe6a3440227a821a9753a98ee4d:create

alter table halodb.gom_rms_x_risk
    add constraint gom_rms_x_risk_fk2
        foreign key ( rxr_riskid,
                      risk_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

