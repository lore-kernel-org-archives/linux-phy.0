Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8093606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fLz76sCV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW09rUa0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sc6ME6qqm3NNzNE44lYTQO0CXzd0446Onlu7P0S3fQ4=; b=fLz76sCVV91PFVNh9bOXfIZR1q
	FmzkYJ4OZzPyb8Cx0WUt13r/zsfiJEvNkn3a7l8I1Pv8TQ81zxPWbeVsM+YKassXenGjLPZCszHTm
	0fat5n4i7kNK7hOkYIFTqnoWFz5/iEdYT61M33HdWVmlEH6US+dmUW7/X4M+UdD9C5HUf/wVXg/G0
	UOVVR7GZWBSnD9Y+fpLUovG3hCRwzvQxayFKc05TZtFoshuT1Vb0PDfKo17FcO6kTGQAZs9ZjNsSB
	62pMjBRkHRlrJ68S+TTdosIJqCkCf08hmiIHuYyQEj8oRlREhcp4kYU7On8YEFTr33xPa4I6cJ0Al
	W3iUcM2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvik-0000000AAcA-1yTL;
	Tue, 22 Dec 2026 08:59:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvij-0000000AAby-1fkZ
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:59:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D6A361B10;
	Tue, 22 Dec 2026 08:59:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2FDC1F000DA;
	Tue, 22 Dec 2026 08:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929984;
	bh=TKYzTd7OKBGHo1j1ZurHHs6C5K2fhxWbm9CgfrzmxKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WW09rUa08QH0UdcoYBP6iIfldOEVt1cMrh0ARikEn7qkmu8W6yZXIKlZofr+L2/j0
	 OoJ4K6VCF2D69KO1v9wi//rySANsWZcue/+CO+ft10jmgy4ze6+EwSP6lh6WoxX8Kc
	 05VCAupycSLCTOynpE4oXstOvQ6ZHu8tgJOZ3h/SfdYi+Gs3KmHU8Pt9M9GJkVaBJW
	 MsCI+YoPfwEeyo9tpaAyxnY6QJVb36Jdi0JphDoWy5pOr9vE3JEgOzT7UYeXHkdlVx
	 /R8aG5PkW82xGM/Kj5U4obRwUVgxNpEF6Rh/X1TwWvB/Fm9DUU5dTdLZMd3TVuUw6G
	 RzqM/xsWN6ywQ==
Message-ID: <sashiko-outbox-284037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
To: "Hariharan Sreedhar" <hariharan.sreedhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:59:43 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogcWNvbTogdmRkYS1xcmVmLXN1cHBseSBiZWxvbmdzIG9uIE5vcmQgVENTUgogIGJpbmRpbmcK
LS0KCmNvbW1pdCA2Y2E1OTY2ZmQ2NmM4ZWY4NjcwNzYyMDQyNTUxOTY5NDc4NWE4N2I3CkF1dGhv
cjogSGFyaWhhcmFuIFNyZWVkaGFyIDxoYXJpaGFyYW4uc3JlZWRoYXJAb3NzLnF1YWxjb21tLmNv
bT4KCmR0LWJpbmRpbmdzOiBwaHk6IHFjb20sbm9yZC1xbXAtZ2VuNXgxNi1wY2llLXBoeTogRG9j
dW1lbnQgdmRkYS1xcmVmIHN1cHBseQoKVGhpcyBjb21taXQgZG9jdW1lbnRzIHRoZSB2ZGRhLXFy
ZWYtc3VwcGx5IHByb3BlcnR5IGZvciB0aGUgUXVhbGNvbW0gTm9yZApRTVAgUENJZSBQSFkgYmlu
ZGluZy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9w
aHkvcWNvbSxub3JkLXFtcC1nZW41eDE2LXBjaWUtcGh5LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20sbm9yZC1xbXAtZ2VuNXgxNi1wY2llLXBoeS55YW1s
Cj4gaW5kZXggZThhNzc5YmNmZTgzNi4uNjY2ZjllZTBmNGM0MiAxMDA2NDQKPiAtLS0gYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20sbm9yZC1xbXAtZ2VuNXgxNi1w
Y2llLXBoeS55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Bo
eS9xY29tLG5vcmQtcW1wLWdlbjV4MTYtcGNpZS1waHkueWFtbAo+IEBAIC0xMDAsNiArMTAwLDgg
QEAgcHJvcGVydGllczoKPiAgCj4gICAgdmRkYS1wbGwtZC1zdXBwbHk6IHRydWUKPiAgCj4gKyAg
dmRkYS1xcmVmLXN1cHBseTogdHJ1ZQo+ICsKPiAgICBxY29tLGxpbmstbW9kZToKPiAgICAgIGRl
c2NyaXB0aW9uOgo+ICAgICAgICBSZWZlcmVuY2UgdG8gdGhlIFRDU1Igc3lzY29uIHJlZ2lzdGVy
IGNvbnRhaW5pbmcgdGhlIFBDSWUgbGluayBtb2RlCgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxk
IHZkZGEtcXJlZi1zdXBwbHkgYmVsb25nIG9uIHRoZSBOb3JkIFRDU1IgY2xvY2sgY29udHJvbGxl
ciBiaW5kaW5nCmluc3RlYWQgb2YgdGhlIFBDSWUgUEhZIGJpbmRpbmc/CgpPbiBOb3JkLCBwY2ll
X3BoeSBnZXRzIGl0cyByZWZlcmVuY2UgY2xvY2sgZnJvbSB0Y3NyY2MgdmlhClRDU1JfUENJRV9D
TEtSRUZfRU4sIGFuZCB0Y3NyY2Mtbm9yZC5jIG93bnMgdGhlIGNsa3JlZl9lbiBnYXRlcyBmb3Ig
b3RoZXIKUEhZcyBzdWNoIGFzIFVYX1NHTUlJIGFuZCBVRlMgYXMgd2VsbC4gIFB1dHRpbmcgdGhl
IFFSRUYgc3VwcGx5IG9uIHRoZQpQQ0llIFBIWSBiaW5kaW5nIGVuY29kZXMgdGhlIHdyb25nIGhh
cmR3YXJlIHRvcG9sb2d5IGluIHRoZSBEVCBBQkkuCgpJdCBhbHNvIGxlYXZlcyBvdGhlciBjb25z
dW1lcnMgb2YgdGhlIHNoYXJlZCBRUkVGIGJsb2NrIHdpdGhvdXQgcmVndWxhdG9yCnZvdGluZyB3
aGVuIFBDSWUgaXMgZGlzYWJsZWQgb3IgdW5ib3VuZCwgYW5kIGxvc2VzIHRoZSBjbGtfcmVmIHNl
cXVlbmNpbmcKZ3VhcmFudGVlIHRoYXQgUVJFRiByZWd1bGF0b3JzIGFyZSBlbmFibGVkIGJlZm9y
ZSBjbGtyZWZfZW4gaXMgYXNzZXJ0ZWQKYW5kIGRpc2FibGVkIGFmdGVyIGl0IGlzIGNsZWFyZWQu
CgpGb2xsb3dpbmcgdGhlIHBhdHRlcm4gaW4gcWNvbSxzZWNhLXRjc3IueWFtbCBhbmQKZHJpdmVy
cy9jbGsvcWNvbS90Y3NyY2Mtc2VjYS5jLCBxY29tLG5vcmQtdGNzcmNjIGNvdWxkIGJlIHNwbGl0
IG91dCBvZgpxY29tLHNtODU1MC10Y3NyLnlhbWwgaW50byBpdHMgb3duIGJpbmRpbmcgZG9jdW1l
bnRpbmcgdGhlIFFSRUYgc3VwcGxpZXMsCndpdGggdGNzcmNjLW5vcmQuYyBtaWdyYXRlZCB0byBx
Y29tX2Nsa19yZWZfcHJvYmUoKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItbm9yZC1wY2llLXZkZGEtcXJlZi12MS0wLTNj
NjBkN2Q1NjBjNUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5n
IGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
