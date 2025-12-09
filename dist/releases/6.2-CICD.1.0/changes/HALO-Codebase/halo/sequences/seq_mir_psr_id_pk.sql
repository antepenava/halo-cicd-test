-- liquibase formatted sql
-- changeset HALO:1764328943603 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_psr_id_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_psr_id_pk.sql:null:78fadba04ef03f4a3cd6e4ce9e39da1b925f2fcd:create

create sequence halo.seq_mir_psr_id_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

