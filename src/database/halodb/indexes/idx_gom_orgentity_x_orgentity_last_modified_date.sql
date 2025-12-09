create index halodb.idx_gom_orgentity_x_orgentity_last_modified_date on
    halodb.gom_orgentity_x_orgentity (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"32c1a7d5c64926a2b93c1bfb38fc5b11c5f6ee5a","type":"INDEX","name":"IDX_GOM_ORGENTITY_X_ORGENTITY_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITY_X_ORGENTITY_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_ORGENTITY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}