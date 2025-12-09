-- liquibase formatted sql
-- changeset HALODB:1764329634305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_gmdn_ct_x_term_gmdn_ct_code_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_gmdn_ct_x_term_gmdn_ct_code_fk.sql:null:b305528f99eb91c06ca90664c7c8ef6c26e9ccf1:create

alter table halodb.gmdn_ct_x_term
    add constraint ref_gmdn_ct_x_term_gmdn_ct_code_fk
        foreign key ( gmdn_ct_code )
            references halodb.gmdn_ct ( gmdn_ct_code )
        enable;

