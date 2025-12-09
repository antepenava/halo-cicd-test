-- liquibase formatted sql
-- changeset HALODB:1764329629909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\cns_gom_dev_mfr_inv_code_choice_mfr_inv_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/cns_gom_dev_mfr_inv_code_choice_mfr_inv_fk.sql:null:2d052473996aec1067c58bc5b300079ed56e6b8d:create

alter table halodb.gom_dev_mfr_inv_code_choice
    add constraint cns_gom_dev_mfr_inv_code_choice_mfr_inv_fk
        foreign key ( gom_dev_mfr_inv_id )
            references halodb.gom_dev_mfr_inv ( gom_dev_mfr_inv_id )
                on delete cascade
        enable;

