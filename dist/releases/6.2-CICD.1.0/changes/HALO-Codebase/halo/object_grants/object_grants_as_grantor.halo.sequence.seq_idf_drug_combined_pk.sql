-- liquibase formatted sql
-- changeset HALO:1764246145129 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_idf_drug_combined_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_idf_drug_combined_pk.sql:null:cf5d040bbfc04abe0192b6c8bcb4f73b5c67e1c3:create

grant select on halo.seq_idf_drug_combined_pk to halodb;

