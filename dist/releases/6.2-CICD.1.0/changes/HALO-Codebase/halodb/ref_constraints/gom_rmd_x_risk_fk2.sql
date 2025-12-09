-- liquibase formatted sql
-- changeset HALODB:1764329632748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rmd_x_risk_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rmd_x_risk_fk2.sql:null:5e6797c342873aceea41dfc5be256123992e2adb:create

alter table halodb.gom_rmd_x_risk
    add constraint gom_rmd_x_risk_fk2
        foreign key ( rxr_riskid,
                      risk_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

