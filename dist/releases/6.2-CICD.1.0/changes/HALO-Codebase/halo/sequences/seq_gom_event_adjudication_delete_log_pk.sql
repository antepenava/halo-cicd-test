-- liquibase formatted sql
-- changeset HALO:1764328928135 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_event_adjudication_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_event_adjudication_delete_log_pk.sql:null:11833e725839031f64a10536c85a1f130be4c94e:create

create sequence halo.seq_gom_event_adjudication_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

