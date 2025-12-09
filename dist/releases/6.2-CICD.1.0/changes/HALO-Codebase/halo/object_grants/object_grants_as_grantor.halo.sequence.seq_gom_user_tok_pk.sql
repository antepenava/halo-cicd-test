-- liquibase formatted sql
-- changeset HALO:1764246144188 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_user_tok_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_user_tok_pk.sql:null:c26710527d0d866d71649d6091efbcef2d8a3347:create

grant select on halo.seq_gom_user_tok_pk to halodb;

