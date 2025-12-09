-- liquibase formatted sql
-- changeset HALO:1764328932670 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_user_tok_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_user_tok_pk.sql:null:520985571b73c3ab086c8bcec09f17462e838b1f:create

create sequence halo.seq_gom_user_tok_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

