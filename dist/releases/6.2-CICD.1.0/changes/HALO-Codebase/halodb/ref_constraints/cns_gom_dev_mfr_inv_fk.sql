-- liquibase formatted sql
-- changeset HALODB:1764329629952 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\cns_gom_dev_mfr_inv_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/cns_gom_dev_mfr_inv_fk.sql:null:c45258ca54c39b31c9bbeea7cd8d68ac4272b3fc:create

alter table halodb.gom_dev_mfr_inv
    add constraint cns_gom_dev_mfr_inv_fk
        foreign key ( gom_e2br3_g_k_device_id )
            references halodb.gom_e2br3_g_k_device ( gom_e2br3_g_k_device_id )
                on delete cascade
        enable;

