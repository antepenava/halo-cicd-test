-- liquibase formatted sql
-- changeset HALO:1764328944237 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_similar_incidents_period_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_similar_incidents_period_pk.sql:null:54b575ac02cdccdfac9c64cd11139c2d8f2029cc:create

create sequence halo.seq_mir_similar_incidents_period_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

