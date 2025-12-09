-- liquibase formatted sql
-- changeset HALODB:1764329632687 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rmd_x_risk_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rmd_x_risk_fk.sql:null:2b35c07fd2ba078e81bc9c755569c6baf09b4ce9:create

alter table halodb.gom_rmd_x_risk
    add constraint gom_rmd_x_risk_fk
        foreign key ( rxr_rmdid,
                      rmd_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

