-- liquibase formatted sql
-- changeset HALODB:1764329636068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_ukab_cert_num_2_li_device_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_ukab_cert_num_2_li_device_info.sql:null:8c82d7759f55abe2d6a1581a14b765cd51ce40b9:create

alter table halodb.mir_dev_ukab_cert_num
    add constraint ref_mir_ukab_cert_num_2_li_device_info
        foreign key ( mir_device_info_id )
            references halodb.mir_device_info ( mir_device_info_id )
        enable;

