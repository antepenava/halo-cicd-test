-- liquibase formatted sql
-- changeset HALO:1764328928310 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_form_configuration_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_form_configuration_pk.sql:null:2047deef94065d288c08344e3c6707d4effab0b7:create

create sequence halo.seq_gom_form_configuration_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

