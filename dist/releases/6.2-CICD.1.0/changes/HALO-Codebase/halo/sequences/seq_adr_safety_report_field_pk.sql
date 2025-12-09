-- liquibase formatted sql
-- changeset HALO:1764328921312 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_safety_report_field_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_safety_report_field_pk.sql:null:bbdc09ca388741a1ff2195c2d514157f6e1407de:create

create sequence halo.seq_adr_safety_report_field_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

