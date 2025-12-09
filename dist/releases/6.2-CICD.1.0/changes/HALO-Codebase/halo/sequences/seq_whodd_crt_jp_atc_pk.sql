-- liquibase formatted sql
-- changeset HALO:1764328957448 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_atc_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_atc_pk.sql:null:165f0244f9ab547855b78c1cf57d55405a581db7:create

create sequence halo.seq_whodd_crt_jp_atc_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

