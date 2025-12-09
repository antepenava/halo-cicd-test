-- liquibase formatted sql
-- changeset HALODB:1764329633034 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rms_x_risk_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rms_x_risk_fk.sql:null:196ec003c3f91445b0eb9ce39e188dcf341cfb35:create

alter table halodb.gom_rms_x_risk
    add constraint gom_rms_x_risk_fk
        foreign key ( rxr_rmsid,
                      rms_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

