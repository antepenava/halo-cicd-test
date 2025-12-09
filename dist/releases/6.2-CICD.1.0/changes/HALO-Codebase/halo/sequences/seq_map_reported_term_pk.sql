-- liquibase formatted sql
-- changeset HALO:1764328934781 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_map_reported_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_map_reported_term_pk.sql:null:9f488ecc8cdee7911c909a42481f42ffeef8a4e9:create

create sequence halo.seq_map_reported_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

