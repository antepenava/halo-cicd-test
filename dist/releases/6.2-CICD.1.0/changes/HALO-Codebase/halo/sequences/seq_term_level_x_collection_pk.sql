-- liquibase formatted sql
-- changeset HALO:1764328950577 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_term_level_x_collection_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_term_level_x_collection_pk.sql:null:06620a7573a3ba432ca819bf012ab589dbe7f77a:create

create sequence halo.seq_term_level_x_collection_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

