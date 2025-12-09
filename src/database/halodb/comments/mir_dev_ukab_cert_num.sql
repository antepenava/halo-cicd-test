comment on table halodb.mir_dev_ukab_cert_num is
    'Notified Bodies Certificate numbers.';

comment on column halodb.mir_dev_ukab_cert_num.last_modified_date is
    'Updated timestamp set by trigger upon update of record.  Used for ETL.';

comment on column halodb.mir_dev_ukab_cert_num.mir_device_info_id is
    'FK';

comment on column halodb.mir_dev_ukab_cert_num.mir_dev_ukab_cert_num_id is
    'PK';


-- sqlcl_snapshot {"hash":"ec5cc3120cad8337f06bed664763227f986235d5","type":"COMMENT","name":"mir_dev_ukab_cert_num","schemaName":"halodb","sxml":""}