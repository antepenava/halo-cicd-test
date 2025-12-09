-- liquibase formatted sql
-- changeset HALODB:1764329113152 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_distrib_country_gom_e2br3_g_k_device_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_distrib_country_gom_e2br3_g_k_device_fk.sql:null:0b0e45cde6610c6dabd698454caadb2202135ef3:create

create index halodb.idx_gom_dev_distrib_country_gom_e2br3_g_k_device_fk on
    halodb.gom_dev_distrib_country (
        gom_e2br3_g_k_device_id
    );

