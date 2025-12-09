-- liquibase formatted sql
-- changeset HALODB:1764329258621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_version_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_version_pk.sql:null:36957e25fa6d31f12cbc1453bb4a35faeb11cbbd:create

create unique index halodb.idx_whodd_b_link_korea_version_pk on
    halodb.whodd_b_link_korea_version (
        whodd_b_link_korea_version_id
    );

