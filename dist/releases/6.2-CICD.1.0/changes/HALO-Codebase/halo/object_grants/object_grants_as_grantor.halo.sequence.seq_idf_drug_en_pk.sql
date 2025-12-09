-- liquibase formatted sql
-- changeset HALO:1764246145212 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_idf_drug_en_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_idf_drug_en_pk.sql:null:fe4257a793398f7bad0534e70b3617107226e70c:create

grant select on halo.seq_idf_drug_en_pk to halodb;

