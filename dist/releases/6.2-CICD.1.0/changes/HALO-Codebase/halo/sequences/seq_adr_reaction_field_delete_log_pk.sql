-- liquibase formatted sql
-- changeset HALO:1764328921121 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_reaction_field_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_reaction_field_delete_log_pk.sql:null:0937abcc78bf767a15ce49852a25fcc29e32d99e:create

create sequence halo.seq_adr_reaction_field_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

