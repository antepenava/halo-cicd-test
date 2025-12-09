-- liquibase formatted sql
-- changeset HALO:1764328927099 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_e_x_references_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_e_x_references_delete_log_pk.sql:null:3c448340bd4c4e9ff48e0c73404ad3b579889f56:create

create sequence halo.seq_gom_e2br3_e_x_references_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

