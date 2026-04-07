// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract KoperasiTani {

    address public owner;

    // Menyimpan data anggota (true = terverifikasi)
    mapping(address => bool) public anggota;

    constructor() {
        owner = msg.sender; // yang deploy jadi admin
    }

    // Modifier hanya admin
    modifier onlyOwner() {
        require(msg.sender == owner, "Bukan admin");
        _;
    }

    // Modifier hanya anggota
    modifier onlyAnggota() {
        require(anggota[msg.sender] == true, "Bukan anggota koperasi");
        _;
    }

    // Tambah anggota
    function tambahAnggota(address _alamat) public onlyOwner {
        anggota[_alamat] = true;
    }

    // Hapus anggota
    function hapusAnggota(address _alamat) public onlyOwner {
        anggota[_alamat] = false;
    }

    // Cek apakah anggota
    function cekAnggota(address _alamat) public view returns (bool) {
        return anggota[_alamat];
    }

    // Contoh fitur khusus: voting
    function voting() public onlyAnggota {
        // logika voting
    }

    // Contoh akses info koperasi
    function infoKoperasi() public view onlyAnggota returns (string memory) {
        return "Informasi khusus koperasi tani";
    }
}