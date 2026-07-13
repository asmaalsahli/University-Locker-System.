<%@ Page Title="My Reservations" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="MyReservations.aspx.cs" Inherits="UniversityLockerSystem.MyReservations" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">My Reservations</h2>
        
        <div class="text-right mb-3">
            <asp:Button ID="btnExportToExcel" runat="server" Text="Export to Excel" 
                CssClass="btn btn-success mr-2" OnClick="btnExportToExcel_Click" />
            <asp:Button ID="btnExportToPDF" runat="server" Text="Export to PDF" 
                CssClass="btn btn-danger" OnClick="btnExportToPDF_Click" />
        </div>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>
        
        <div class="table-responsive">
            <asp:GridView ID="gvReservations" runat="server" AutoGenerateColumns="False" 
                CssClass="table table-striped table-bordered" Width="100%"
                OnRowCommand="gvReservations_RowCommand" 
                OnRowDataBound="gvReservations_RowDataBound"
                OnRowCancelingEdit="gvReservations_RowCancelingEdit"
                DataKeyNames="ReservationID" EmptyDataText="You don't have any reservations yet.">
                <Columns>
                    <asp:BoundField DataField="ReservationID" HeaderText="Reservation #" />
                    <asp:BoundField DataField="BuildingName" HeaderText="Building" />
                    <asp:BoundField DataField="FloorName" HeaderText="Floor" />
                    <asp:BoundField DataField="LockerNumber" HeaderText="Locker" />
                    <asp:BoundField DataField="Size" HeaderText="Size" />
                    <asp:BoundField DataField="ReservationType" HeaderText="Type" />
                    <asp:BoundField DataField="StartDate" HeaderText="Start Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="EndDate" HeaderText="End Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="AccessMethod" HeaderText="Access Method" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="250px" ItemStyle-CssClass="text-center">
                        <ItemTemplate>
                            <div class="btn-group" role="group">
                                <asp:Button ID="btnRenew" runat="server" Text="Renew" CommandName="Renew" 
                                    CommandArgument='<%# Eval("ReservationID") %>' 
                                    CssClass="btn btn-warning btn-sm" ToolTip="Renew this reservation" />
                                
                                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CommandName="Cancel" 
                                    CommandArgument='<%# Eval("ReservationID") %>' 
                                    CssClass="btn btn-danger btn-sm" ToolTip="Cancel this reservation" />
                                
                                <asp:Button ID="btnPrint" runat="server" Text="Print" CommandName="Print" 
                                    CommandArgument='<%# Eval("ReservationID") %>' 
                                    CssClass="btn btn-info btn-sm" ToolTip="Print confirmation" />
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataRowStyle CssClass="text-center" />
            </asp:GridView>
        </div>
    </div>

    <style type="text/css">
        .alert {
            display: block;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid transparent;
            border-radius: 4px;
        }
        .alert-danger {
            color: #a94442;
            background-color: #f2dede;
            border-color: #ebccd1;
        }
        .alert-success {
            color: #3c763d;
            background-color: #dff0d8;
            border-color: #d6e9c6;
        }
        .alert-info {
            color: #31708f;
            background-color: #d9edf7;
            border-color: #bce8f1;
        }
        .btn-sm {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
            line-height: 1.5;
            border-radius: 0.2rem;
        }
        .btn-group .btn {
            margin-right: 5px;
        }
        .btn-group .btn:last-child {
            margin-right: 0;
        }
    </style>
</asp:Content>