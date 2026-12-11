Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BCF606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 11:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fv9F9jeQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk2CdPaP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UzNYZWhbaQa8w46J//8x5V4w/gGJSMMh7afSqewFzrE=; b=Fv9F9jeQaG+1BUKL1F7orY3M4C
	byZdJvo72Y9jl50Gohf8vneKCHsTrzOCEuModrsiXGS0gXWAO+OlikSHuid/6Nj3I7hubJE233CId
	74Bu7G3QTNQK7GWA0xVpaZMjhqX86I1A/rvY8unJZsn9Ne3KVaba5MRGbZWVxLYkbkZYXNS77uVbG
	rvA9tZfj9UAtNH3wB3oNg3GVHSyNI+cFoi/mq6eJdqH3LmZ8H5YHOsR1T2FSM16qGYSpLiq9s3UE5
	Ew4a18RArenH/rCH2RYCV3T8DvZlZ3fBKgNRGNyUQl7TlRhislBs5+Dttl6ymq5YLobQzdDUmu7XC
	aOvfPVqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyeX-00000000XUl-49uA;
	Fri, 11 Dec 2026 11:19:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyeW-00000000XUW-2ZZn
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 11:19:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BDDFD60CA0;
	Fri, 11 Dec 2026 11:19:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA111F0093B;
	Fri, 11 Dec 2026 11:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987943;
	bh=Ev5gRLOgChHAvOCVg1OYK1gDj46pBn81oyRsHiJo7lA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hk2CdPaPhnaAiqh0EP7KwgJNLdtfAV3a6Vg3Otfrc7Q4GkjNh7LHVsAKe8+w3rSKv
	 dp2MoK0DFDEYOri6ijEjTZlZs6VvlcNvbS/re7UoMZuKsI4sd0oxnkXjOYSfgQBqpt
	 fYRUqUbj2wZsnu++pERa0O5LsQKVCdtl71hmUzA36H2N6WKLV1qCeOWba2LUz7xIE1
	 E/pXXwxCT4dscFQe6yxfdY4RQL9GqImLbzBFCGYwQVKg3CDhgNV8vK/WKS4Dt4JMAB
	 KiSCrs8HKBHpnmzRaYdPFSkEaoxB1cODCg5H2LCSG3SnJrVfYQJd1VJTdyVRMbfnQH
	 YZjO21ZmcB3lA==
Message-ID: <sashiko-outbox-263249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/10] dt-bindings: display/msm: Document Nord MDSS
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-nord-drv-dt-v5-4-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-4-e33a86730caa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:19:02 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXkvbXNtOiBub24tY2Fub25pY2FsIHByb3BlcnR5IG9yZGVyIGluIE5vcmQKICBNRFNTIGV4YW1w
bGUKLS0KCmNvbW1pdCBlZDg4OTlhMzNiYWM0Y2Y0OTU4OWZkYzk1YWQ3NzdkZjU2MWUxMmI4CkF1
dGhvcjogTWFoYWRldmFuIFAgPG1haGFkZXZhbi5wQG9zcy5xdWFsY29tbS5jb20+CgpkdC1iaW5k
aW5nczogZGlzcGxheS9tc206IERvY3VtZW50IE5vcmQgTURTUwoKVGhpcyBjb21taXQgYWRkcyBh
IERUIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgUXVhbGNvbW0gTm9yZCBkaXNwbGF5IHN1YnN5c3Rl
bQooTURTUyAxMi4xIHdpdGggRFBVIDE0OTlBIGFuZCB0d28gRGlzcGxheVBvcnQgY29udHJvbGxl
cnMpLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rp
c3BsYXkvbXNtL3Fjb20sbm9yZC1tZHNzLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvZGlzcGxheS9tc20vcWNvbSxub3JkLW1kc3MueWFtbAo+IG5ldyBmaWxlIG1vZGUg
MTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uZGI0Mzc5MDA4YzU4YQo+IC0tLSAvZGV2L251
bGwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9tc20v
cWNvbSxub3JkLW1kc3MueWFtbAoKWyAuLi4gXQoKPiArICAgIGRpc3BsYXktc3Vic3lzdGVtQGFl
MDAwMDAgewo+ICsgICAgICAgIGNvbXBhdGlibGUgPSAicWNvbSxub3JkLW1kc3MiOwo+ICsgICAg
ICAgIHJlZyA9IDwweDBhZTAwMDAwIDB4MTAwMD47Cj4gKyAgICAgICAgcmVnLW5hbWVzID0gIm1k
c3MiOwo+ICsKPiArICAgICAgICBjbG9ja3MgPSA8JmRpc3BjYzAgTURTU19ESVNQX0NDX01EU1Nf
QUhCX0NMSz4sCj4gKyAgICAgICAgICAgICAgICAgPCZud2djYyBOV19HQ0NfRElTUF8wX0hGX0FY
SV9DTEs+LAo+ICsgICAgICAgICAgICAgICAgIDwmZGlzcGNjMCBNRFNTX0RJU1BfQ0NfTURTU19N
RFBfQ0xLPjsKPiArICAgICAgICBjbG9jay1uYW1lcyA9ICJpZmFjZSIsICJidXMiLCAiY29yZSI7
Cj4gKwo+ICsgICAgICAgIGlvbW11cyA9IDwmYXBwc19zbW11XzEgMHgzZTAgMHgyPjsKPiArCj4g
KyAgICAgICAgaW50ZXJjb25uZWN0cyA9IDwmbW1zc19ub2MgTUFTVEVSX01EUDAgUUNPTV9JQ0Nf
VEFHX0FMV0FZUwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgJm1jX3ZpcnQgU0xBVkVfRUJJ
MSBRQ09NX0lDQ19UQUdfQUxXQVlTPiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgPCZoc2Nu
b2MgTUFTVEVSX0FQUFNTX1BST0MgUUNPTV9JQ0NfVEFHX0FDVElWRV9PTkxZCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAmY29uZmlnX25vYyBTTEFWRV9ESVNQTEFZX0NGRyBRQ09NX0lDQ19U
QUdfQUNUSVZFX09OTFk+Owo+ICsgICAgICAgIGludGVyY29ubmVjdC1uYW1lcyA9ICJtZHAwLW1l
bSIsICJjcHUtY2ZnIjsKPiArCj4gKyAgICAgICAgaW50ZXJydXB0cyA9IDxHSUNfU1BJIDkzMCBJ
UlFfVFlQRV9MRVZFTF9ISUdIPjsKPiArICAgICAgICBpbnRlcnJ1cHQtY29udHJvbGxlcjsKPiAr
ICAgICAgICAjaW50ZXJydXB0LWNlbGxzID0gPDE+Owo+ICsKPiArICAgICAgICBwb3dlci1kb21h
aW5zID0gPCZkaXNwY2MwIE1EU1NfRElTUF9DQ19NRFNTX0NPUkVfR0RTQz47Cj4gKyAgICAgICAg
cmVzZXRzID0gPCZkaXNwY2MwIE1EU1NfRElTUF9DQ19NRFNTX0NPUkVfQkNSPjsKPiArCj4gKyAg
ICAgICAgI2FkZHJlc3MtY2VsbHMgPSA8MT47Cj4gKyAgICAgICAgI3NpemUtY2VsbHMgPSA8MT47
Cj4gKyAgICAgICAgcmFuZ2VzOwo+ICsKPiArICAgICAgICBkaXNwbGF5LWNvbnRyb2xsZXJAYWUw
MTAwMCB7Cj4gKyAgICAgICAgICAgIGNvbXBhdGlibGUgPSAicWNvbSxub3JkLWRwdSI7Cj4gKyAg
ICAgICAgICAgIHJlZyA9IDwweDBhZTAxMDAwIDB4OGYwMDA+LAo+ICsgICAgICAgICAgICAgICAg
ICA8MHgwYWViMDAwMCAweDMwMDA+Owo+ICsgICAgICAgICAgICByZWctbmFtZXMgPSAibWRwIiwg
InZiaWYiOwo+ICsKPiArICAgICAgICAgICAgaW50ZXJydXB0LXBhcmVudCA9IDwmbWRzcz47Cj4g
KyAgICAgICAgICAgIGludGVycnVwdHMgPSA8MD47Cj4gKwo+ICsgICAgICAgICAgICBjbG9ja3Mg
PSA8Jm53Z2NjIE5XX0dDQ19ESVNQXzBfSEZfQVhJX0NMSz4sCj4gKyAgICAgICAgICAgICAgICAg
ICAgIDwmZGlzcGNjMCBNRFNTX0RJU1BfQ0NfTURTU19BSEJfQ0xLPiwKPiArICAgICAgICAgICAg
ICAgICAgICAgPCZkaXNwY2MwIE1EU1NfRElTUF9DQ19NRFNTX01EUF9MVVRfQ0xLPiwKPiArICAg
ICAgICAgICAgICAgICAgICAgPCZkaXNwY2MwIE1EU1NfRElTUF9DQ19NRFNTX01EUF9DTEs+LAo+
ICsgICAgICAgICAgICAgICAgICAgICA8JmRpc3BjYzAgTURTU19ESVNQX0NDX01EU1NfVlNZTkNf
Q0xLPjsKPiArICAgICAgICAgICAgY2xvY2stbmFtZXMgPSAibnJ0X2J1cyIsICJpZmFjZSIsICJs
dXQiLCAiY29yZSIsICJ2c3luYyI7CgpbU2V2ZXJpdHk6IExvd10KSW4gZGlzcGxheS1jb250cm9s
bGVyQGFlMDEwMDAsIHNob3VsZCBpbnRlcnJ1cHQtcGFyZW50IGFuZCBpbnRlcnJ1cHRzIGJlCnBs
YWNlZCBhZnRlciBjbG9ja3MgYW5kIGNsb2NrLW5hbWVzIChhbmQgYmVmb3JlIHBvd2VyLWRvbWFp
bnMpIHRvIG1hdGNoIHRoZQpjYW5vbmljYWwgRFQgcHJvcGVydHkgb3JkZXI/CgpTaW1pbGFybHks
IGluIGRpc3BsYXktc3Vic3lzdGVtQGFlMDAwMDAsIHJhbmdlcyBpcyBwbGFjZWQgYWZ0ZXIgc3Rh
bmRhcmQKcHJvcGVydGllcyBpbnN0ZWFkIG9mIGltbWVkaWF0ZWx5IGFmdGVyIHJlZyBhbmQgcmVn
LW5hbWVzIGFzIGV4cGVjdGVkIGJ5CkRvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9k
dHMtY29kaW5nLXN0eWxlLnJzdCBhbmQKc2NyaXB0cy9kdGMvZHQtY2hlY2stc3R5bGUuCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYx
MjExLW5vcmQtZHJ2LWR0LXY1LTAtZTMzYTg2NzMwY2FhQG9zcy5xdWFsY29tbS5jb20/cGFydD00
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
