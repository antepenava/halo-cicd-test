-- liquibase formatted sql
-- changeset HALO:1764324667031 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_tmp_src_xml.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_tmp_src_xml.sql:null:0ba602c36545406e3a1a764d4b3b9dc8428b08fa:create

grant alter on halo.seq_tmp_src_xml to halodb;

grant select on halo.seq_tmp_src_xml to halodb;

-- grant select on halo.seq_tmp_src_xml to insiferoot;

