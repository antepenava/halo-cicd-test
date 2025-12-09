-- liquibase formatted sql
-- changeset HALO:1764328929641 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_med_concepts_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_med_concepts_pk.sql:null:2e6224000653dc8a07cfe8212b82acd792523d5b:create

create sequence halo.seq_gom_med_concepts_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

