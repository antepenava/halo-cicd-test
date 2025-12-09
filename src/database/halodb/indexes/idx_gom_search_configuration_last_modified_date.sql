create index halodb.idx_gom_search_configuration_last_modified_date on
    halodb.gom_search_configuration (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"64e8724891516df7c323a2dbb8044afb7e6e585b","type":"INDEX","name":"IDX_GOM_SEARCH_CONFIGURATION_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_SEARCH_CONFIGURATION_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_SEARCH_CONFIGURATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}