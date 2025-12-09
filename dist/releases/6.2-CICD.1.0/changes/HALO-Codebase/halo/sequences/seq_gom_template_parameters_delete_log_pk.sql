-- liquibase formatted sql
-- changeset HALO:1764328932384 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_template_parameters_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_template_parameters_delete_log_pk.sql:null:304ef820ca441d9759435dabf9e26f37c669b1bb:create

create sequence halo.seq_gom_template_parameters_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

