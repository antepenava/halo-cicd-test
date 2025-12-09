-- liquibase formatted sql
-- changeset HALO:1764324647040 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.openfda_json_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.openfda_json_seq.sql:null:9470de77c95577c324c2324970171ba634091256:create

grant alter on halo.openfda_json_seq to halodb;

grant select on halo.openfda_json_seq to halodb;

-- grant select on halo.openfda_json_seq to insiferoot;

