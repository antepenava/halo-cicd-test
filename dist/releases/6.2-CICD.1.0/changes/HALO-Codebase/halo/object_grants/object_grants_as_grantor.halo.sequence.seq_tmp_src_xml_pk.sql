-- liquibase formatted sql
-- changeset HALO:1764324667079 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_tmp_src_xml_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_tmp_src_xml_pk.sql:null:03c4d1e36cac56538632261687be5351f905689a:create

grant alter on halo.seq_tmp_src_xml_pk to halodb;

grant select on halo.seq_tmp_src_xml_pk to halodb;

-- grant select on halo.seq_tmp_src_xml_pk to insiferoot;

