create or replace type halo.obj_report_criteria_list as object (
        master_id  number(38, 10),
        revision   number(38, 10),
        product_id number(38, 10),
        event_id   number(38, 10)
);
/


-- sqlcl_snapshot {"hash":"52f4b1d320f1acd49efe81add9cb20772f4a3116","type":"TYPE_SPEC","name":"OBJ_REPORT_CRITERIA_LIST","schemaName":"HALO","sxml":""}