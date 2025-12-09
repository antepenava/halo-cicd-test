create index halodb.idx_gom_event_adjudication_last_modified_date on
    halodb.gom_event_adjudication (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"48b770293685f81228ccd7a3c0f81670f4d4845c","type":"INDEX","name":"IDX_GOM_EVENT_ADJUDICATION_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_ADJUDICATION_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_ADJUDICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}