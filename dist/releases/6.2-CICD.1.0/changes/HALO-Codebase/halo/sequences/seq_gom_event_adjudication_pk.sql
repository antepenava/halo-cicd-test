-- liquibase formatted sql
-- changeset HALO:1764328928193 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_event_adjudication_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_event_adjudication_pk.sql:null:9b3af482bff140d0fa5d778e8e3a1e5622d4b4c5:create

create sequence halo.seq_gom_event_adjudication_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

