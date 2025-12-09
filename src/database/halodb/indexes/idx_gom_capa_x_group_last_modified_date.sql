create index halodb.idx_gom_capa_x_group_last_modified_date on
    halodb.gom_capa_x_group (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"6e7902cd0ca5ff1b0ae6408d54a9c023df4510a7","type":"INDEX","name":"IDX_GOM_CAPA_X_GROUP_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_CAPA_X_GROUP_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_CAPA_X_GROUP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}