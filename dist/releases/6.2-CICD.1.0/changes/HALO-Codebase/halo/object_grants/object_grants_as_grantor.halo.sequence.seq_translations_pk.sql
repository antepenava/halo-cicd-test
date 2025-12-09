-- liquibase formatted sql
-- changeset HALO:1764246155613 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_translations_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_translations_pk.sql:null:dd20f1eb4271f0290638f291ca22902b938126ec:create

grant select on halo.seq_translations_pk to halodb;

