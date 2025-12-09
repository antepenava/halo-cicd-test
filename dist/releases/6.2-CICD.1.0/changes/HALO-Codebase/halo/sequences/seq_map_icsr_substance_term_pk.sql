-- liquibase formatted sql
-- changeset HALO:1764328934690 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_map_icsr_substance_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_map_icsr_substance_term_pk.sql:null:1b1f195c25b77c8ffe44ac7f58592c97c6d1154a:create

create sequence halo.seq_map_icsr_substance_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

