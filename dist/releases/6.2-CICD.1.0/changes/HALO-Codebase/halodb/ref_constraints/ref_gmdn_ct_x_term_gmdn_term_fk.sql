-- liquibase formatted sql
-- changeset HALODB:1764329634368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_gmdn_ct_x_term_gmdn_term_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_gmdn_ct_x_term_gmdn_term_fk.sql:null:0912654facf11f37e57f4054cfb79ea39192fc36:create

alter table halodb.gmdn_ct_x_term
    add constraint ref_gmdn_ct_x_term_gmdn_term_fk
        foreign key ( gmdn_code )
            references halodb.gmdn_term ( gmdn_code )
        enable;

