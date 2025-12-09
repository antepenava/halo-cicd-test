-- liquibase formatted sql
-- changeset HALO:1764246145475 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_idf_id_mapping_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_idf_id_mapping_pk.sql:null:b0b5b6fbdb28cce8c8a8c5c49f58820afe1ba3ce:create

grant select on halo.seq_idf_id_mapping_pk to halodb;

