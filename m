Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF1D606A33A
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 04:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TQi8/c6L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faMSPvWZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BLjnsLxiE3ZXGPfTGUsTNcGPVTFy74xRrhcQkjYqEmY=; b=TQi8/c6LzALNx/43s7hXDqJRxE
	FE57nfUYCzyP16ZtketW4kmmi3VItbStYrUZb46ZxqVNQNdcO30RDl9SyHMqzAFPvkglFf+B/R2Ck
	T6ChhrtdEYyFOiolQkGMnaywDnc2DbLRUoWDmE3uTQYT+RT5f1YDlDRvcyIU5lFGtjvwogltJONsK
	4E/MVx+Cy9lPW/YvDytZjmVFkcCzSV99pRbEdakW9SSijYIKZckC/2T7pff402NhA/vUm7xQRilOP
	0p64pWNPq6C5sSKcEpxQvSNFJqya+Ifi8KOnMMYbl4UPYI8qWgBphPtne3JE+B1AwCwEUClR9qUqn
	BPop7yAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xan1e-00000008Bf1-438s;
	Tue, 08 Dec 2026 04:42:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xan1d-00000008Ber-3QO2
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 04:42:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4399441112;
	Tue,  8 Dec 2026 04:42:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFCDD1F0092B;
	Tue,  8 Dec 2026 04:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704921;
	bh=o97RjKgUXwtZAirYTmX2UFzZcrdakhksqA/dW3j/VMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=faMSPvWZC5nw1sqWx3VTW8xl1FePZ+FYAJREiHQOJO4ur+NcfNXzZqjPDba9LV0SI
	 lrssry3MMv3YQViTG55UdXAuUAv5R9w4dSl7y8d1DQw9bet6N8hYGsRri/sY/dWgoU
	 ERuWWAfNaiJCIZucn91xzZ2xgIPspd9ImTpmyKNrOYzfzDItc+nnxeRKOT6ZZq6xSj
	 SfZ1b8EVG+2jfdgHMWPlKzos9QqP6qbfHnMrSR1OsZk1K92mSZKkm3tcFZKWcNTnJQ
	 7br5VpbKq9KL/ujd+zXUCUFloTFDxY6q81RjY/CWm2xNSWmB3BHyBQgaEDCicaQox7
	 VSKBwap3+6dBA==
Message-ID: <sashiko-outbox-255757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 04:42:00 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBjbGs6IHFjb206IGdjYy1n
bHltdXI6IGRyb3BwaW5nIFBXUlNUU19SRVRfT04gYmVmb3JlIFVTQi9QSFkKICBod21vZGUgc3Vw
cG9ydAotIFtNZWRpdW1dIGNsazogcWNvbTogZ2NjLWdseW11cjogbWlzc2luZyBnZXRfaHdtb2Rl
X2Rldi9kZXRhY2hfZGV2CiAgZGVzeW5jcyBod19zdGF5X29uCi0tCgpjb21taXQgMTIzOTgyMDdi
NzI1YzgwYmJiMWM3N2QxOWIzNmMwY2JlZjc1ZTNkMwpBdXRob3I6IEphZ2FkZWVzaCBLb25hIDxq
YWdhZGVlc2gua29uYUBvc3MucXVhbGNvbW0uY29tPgoKY2xrOiBxY29tOiBnY2MtZ2x5bXVyOiBS
ZWdpc3RlciBzZXRfaHdtb2RlX2RldiBjYWxsYmFjayBmb3IgVVNCLCBQQ0llIEdEU0NzCgpUaGlz
IGNvbW1pdCByZWdpc3RlcnMgZ2RzY19zZXRfaHdfc3RheV9vbiBhcyB0aGUgc2V0X2h3bW9kZV9k
ZXYgY2FsbGJhY2sKZm9yIHRoZSBHbHltdXIgUENJZSBhbmQgVVNCIEdEU0NzIGFuZCBzd2l0Y2hl
cyB0ZW4gVVNCIGNvbnRyb2xsZXIgYW5kIFBIWQpHRFNDcyBmcm9tIFBXUlNUU19SRVRfT04gdG8g
UFdSU1RTX09GRl9PTi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL3Fjb20vZ2NjLWdseW11
ci5jIGIvZHJpdmVycy9jbGsvcWNvbS9nY2MtZ2x5bXVyLmMKPiBpbmRleCAxODZjNzc5ZTMwODQ2
Li40ZWY2ZDFhNDNkNmUyIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL3Fjb20vZ2NjLWdseW11
ci5jCj4gKysrIGIvZHJpdmVycy9jbGsvcWNvbS9nY2MtZ2x5bXVyLmMKPiBAQCAtNzQ4NSw2ICs3
NDg1LDcgQEAgc3RhdGljIHN0cnVjdCBnZHNjIGdjY19wY2llXzBfdHVubmVsX2dkc2MgPSB7Cj4g
IAkuY29sbGFwc2VfbWFzayA9IEJJVCgyKSwKPiAgCS5wZCA9IHsKPiAgCQkubmFtZSA9ICJnY2Nf
cGNpZV8wX3R1bm5lbF9nZHNjIiwKPiArCQkuc2V0X2h3bW9kZV9kZXYgPSBnZHNjX3NldF9od19z
dGF5X29uLAo+ICAJfSwKPiAgCS5wd3JzdHMgPSBQV1JTVFNfT0ZGX09OLAo+ICAJLmZsYWdzID0g
UE9MTF9DRkdfR0RTQ1IgfCBSRVRBSU5fRkZfRU5BQkxFIHwgVk9UQUJMRSwKCltTZXZlcml0eTog
TWVkaXVtXQpDYW4gcmVnaXN0ZXJpbmcgc2V0X2h3bW9kZV9kZXYgPSBnZHNjX3NldF9od19zdGF5
X29uIHdpdGhvdXQKZ2V0X2h3bW9kZV9kZXYgb3IgZGV0YWNoX2RldiBhY3Jvc3MgdGhlc2UgUENJ
ZSBhbmQgVVNCIEdEU0NzIGxlYXZlCnNjLT5od19zdGF5X29uIHN0dWNrIHRydWUgYWZ0ZXIgYSBj
b25zdW1lciB1bmJpbmRzIGFuZCByZWJpbmRzPwoKV2hlbiBhIEdseW11ciBRTVAgVVNCIG9yIGNv
bWJvIFBIWSBzdXNwZW5kcyB3aGlsZSBpbml0aWFsaXplZCwgaXQgc2V0cwpzYy0+aHdfc3RheV9v
biA9IHRydWUgYW5kIGRvZXMgbm90IGNsZWFyIGl0IG9uIHJlc3VtZS4gIFVuYmluZGluZyB0aGUg
UEhZCmZyZWVzIGdwZF9kYXRhIGluIGdlbnBkX3JlbW92ZV9kZXZpY2UoKSB3aXRob3V0IGNsZWFy
aW5nIHNjLT5od19zdGF5X29uLApzbyBnZHNjX2Rpc2FibGUoKSBsZWF2ZXMgdGhlIEdEU0MgcG93
ZXJlZCBvbiB3aXRoIG5vIGNvbnN1bWVycy4KCk9uIHJlYmluZCwgZ2VucGRfYWRkX2RldmljZSgp
IGluaXRpYWxpemVzIGdwZF9kYXRhLT5od19tb2RlIHRvIGZhbHNlCmJlY2F1c2UgZ2V0X2h3bW9k
ZV9kZXYgaXMgTlVMTC4gIEEgbGF0ZXIgZGV2X3BtX2dlbnBkX3NldF9od21vZGUoZGV2LApmYWxz
ZSkgc2hvcnQtY2lyY3VpdHMgb24gZGV2X2dwZF9kYXRhKGRldiktPmh3X21vZGUgPT0gZW5hYmxl
LCBrZWVwaW5nCnRoZSBHRFNDIHBvd2VyZWQgb24gd2hlbiBpZGxlIHdoaWxlIGdlbnBkIHJlcG9y
dHMgc29mdHdhcmUgbW9kZS4KCmdkc2NfaW5pdCgpIGFsc28gZG9lcyBub3QgcmVzZXQgc2MtPmh3
X3N0YXlfb24gb24gdGhlIHN0YXRpYyBzdHJ1Y3QgZ2RzYwpnbG9iYWxzIGlmIGdjYy1nbHltdXIg
aXRzZWxmIGlzIHVuYm91bmQgYW5kIHJlYm91bmQuICBXaXJpbmcKZ2V0X2h3bW9kZV9kZXYgYW5k
IGNsZWFyaW5nIHNjLT5od19zdGF5X29uIG9uIGRldGFjaCBhbmQgaW4gZ2RzY19pbml0KCkKd291
bGQga2VlcCBnZW5wZCBhbmQgdGhlIEdEU0Mgc3RhdGUgaW4gc3luYy4KClsgLi4uIF0KCj4gQEAg
LTc2NzcsOCArNzY5MCw5IEBAIHN0YXRpYyBzdHJ1Y3QgZ2RzYyBnY2NfdXNiMjBfcHJpbV9nZHNj
ID0gewo+ICAJLmNsa19kaXNfd2FpdF92YWwgPSAweGYsCj4gIAkucGQgPSB7Cj4gIAkJLm5hbWUg
PSAiZ2NjX3VzYjIwX3ByaW1fZ2RzYyIsCj4gKwkJLnNldF9od21vZGVfZGV2ID0gZ2RzY19zZXRf
aHdfc3RheV9vbiwKPiAgCX0sCj4gLQkucHdyc3RzID0gUFdSU1RTX1JFVF9PTiwKPiArCS5wd3Jz
dHMgPSBQV1JTVFNfT0ZGX09OLAo+ICAJLmZsYWdzID0gUE9MTF9DRkdfR0RTQ1IgfCBSRVRBSU5f
RkZfRU5BQkxFLAo+ICB9OwoKW1NldmVyaXR5OiBIaWdoXQpEb2VzIGRyb3BwaW5nIFBXUlNUU19S
RVRfT04gb24gdGhlc2UgdGVuIFVTQiBjb250cm9sbGVyIGFuZCBQSFkgR0RTQ3MKYmVmb3JlIGFu
eSBVU0Igb3IgUEhZIGNvbnN1bWVyIGNhbGxzIGRldl9wbV9nZW5wZF9zZXRfaHdtb2RlKCkKcmVp
bnRyb2R1Y2UgdGhlIFVTQiByZXN1bWUgcmVncmVzc2lvbiBmaXhlZCBieSBjb21taXQgMzk0Nzdj
MzQ0ZGE0CigiY2xrOiBxY29tOiBnY2MtZ2x5bXVyOiBVc2UgUFdSU1RTX1JFVF9PTiBmbGFnIGZv
ciBVU0IgR0RTQ3MiKT8KCkF0IHRoaXMgY29tbWl0LCBuZWl0aGVyIGR3YzMtcWNvbSBub3IgdGhl
IFFNUCBQSFkgZHJpdmVycyBjYWxsCmRldl9wbV9nZW5wZF9zZXRfaHdtb2RlKCksIHNvIHNjLT5o
d19zdGF5X29uIHN0YXlzIGZhbHNlLiAgRHVyaW5nIFVTQgpob3N0LW1vZGUgcnVudGltZSBvciBz
eXN0ZW0gc3VzcGVuZCwgZ2RzY19kaXNhYmxlKCkgbm93IGNvbGxhcHNlcyBhbGwgdGVuClVTQiBH
RFNDcywgZHJvcHBpbmcgaGFyZHdhcmUgc3RhdGUgdGhhdCByZXN1bWUgZG9lcyBub3QgcmVpbml0
aWFsaXplLgoKTGF0ZXIgcGF0Y2hlcyBpbiB0aGlzIHNlcmllcyAoY29tbWl0ICJ1c2I6IGR3YzM6
IHFjb206IEFkZCBzdXBwb3J0IHRvCmtlZXAgR0RTQyBPbiBkdXJpbmcgaG9zdCBtb2RlIGJ1cyBz
dXNwZW5kIiBhbmQgdGhlIFFNUCBjb21iby9VU0IgUEhZCmh3bW9kZSBwYXRjaGVzKSBhZGQgdGhl
IGNvbnN1bWVyIGNhbGxzLCBidXQgc3dpdGNoaW5nIGhlcmUgYnJlYWtzCmJpc2VjdGFiaWxpdHkg
YW5kIHJlZ3Jlc3NlcyBpZiBjbGsgbWVyZ2VzIGFoZWFkIG9mIHVzYiBhbmQgcGh5LgoKS2VlcGlu
ZyBQV1JTVFNfUkVUX09OIGhlcmUgYW5kIHN3aXRjaGluZyB0aGUgR2x5bXVyIFVTQiBHRFNDcyB0
bwpQV1JTVFNfT0ZGX09OIGluIGEgc2VwYXJhdGUgcGF0Y2ggYWZ0ZXIgdGhlIFVTQiBhbmQgUEhZ
IGNvbnN1bWVyIHBhdGNoZXMKd291bGQgYXZvaWQgdGhpcyByZWdyZXNzaW9uLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwOC11
c2ItcGNpZS1nZHNjLXN1c3BlbmQtdjItMC05ZDllZjJlNDg0MzRAb3NzLnF1YWxjb21tLmNvbT9w
YXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
