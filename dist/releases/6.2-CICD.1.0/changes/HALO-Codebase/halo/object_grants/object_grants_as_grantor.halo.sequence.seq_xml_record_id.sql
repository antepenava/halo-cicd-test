-- liquibase formatted sql
-- changeset HALO:1764324671946 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_xml_record_id.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_xml_record_id.sql:null:c4f48c7836e06c341604e19e452ed9c45e2a908e:create

grant alter on halo.seq_xml_record_id to halodb;

grant select on halo.seq_xml_record_id to halodb;

-- grant select on halo.seq_xml_record_id to insiferoot;

