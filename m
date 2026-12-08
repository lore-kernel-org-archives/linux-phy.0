Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6754606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdE2gE/r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5JgcZA5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H8KHBXJsEwbm5t3EyDBr9DgawBNkOZbYrgcQ9crE6IY=; b=jdE2gE/r6SeH/JTaHS0GzZYZog
	3yXKwpox92+VCAeuA2sjUhIMNo9/U82+q0yJ1ye0a9Pi0gnY6mvfyxy2ZzC4fv1QaGnwjVezmLJoN
	Mrz/r3LXZp85JIw9kWu7Y23VEv70qhwS+6sDIyi/8F5nAjn7LxRNvYcOPr5n24Ic0ZJEiBBtR8W4X
	4pkrbDuBD+dd8Q6PyxkY539peZrPpJm2BK6Ny+wyFI3KXXoWjxtZksCj+zCe8DjXTKyZVoESALmuN
	5RZcxNX+2d+gT3Z0FruPzye+Ww8p1KtKEgsW65pNbTAHJI1BZTxxflQzgCc+nBSbfzphXGQUWTVS8
	++t9ekHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanKx-00000008CLr-0K2A;
	Tue, 08 Dec 2026 05:01:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanKv-00000008CLJ-24jr
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:01:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E322340B38;
	Tue,  8 Dec 2026 05:01:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7606C1F00936;
	Tue,  8 Dec 2026 05:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706115;
	bh=uPbjkRIMXYMkcnMHKktCdcYwyIv6SWOrP0uTrXVo9kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5JgcZA5lQvfzOc155tDTG1EsViANMxn01JBFFsGV2c9GeY/2CuEFw7kg2nWgfJzP
	 86Tctjx6O1leVbbfoKIbE0cVJJzaIpeSxI4iGNe3Wz0+5SYQDqcVASakkab0Vxvuzv
	 tHFrfIv4Wf1G5jMEX++6mK7YcBhRMfRg0gmseUrPpQjq4Tr+tKPvBsyh+r4u8oxUWZ
	 xWI09o+5zJNzC2Tz3NMmwagEAuLkT9n0N029gwTkcSrQJuHAJmmo1LhZxem3Sxmm+w
	 VW4tJ5LgIWj2yO+Uhmked5LHu52u6X5gCm025R5Hcf1vgXgPpNgsZUBQxHlvhpGz56
	 9V7CrykJWZbUw==
Message-ID: <sashiko-outbox-255764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:01:55 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBxY29tOiBnY2Mt
c2hpa3JhOiBQV1JTVFNfUkVUX09OIG1ha2VzIFVTQgogIGdkc2Nfc2V0X2h3X3N0YXlfb24oKSBh
IG5vLW9wCi0tCgpjb21taXQgM2NjZWUwNDMwYTkyNDdjY2E1ZDY3OGI4YzI5Y2U5NTJlYjc5NGQz
NQpBdXRob3I6IEphZ2FkZWVzaCBLb25hIDxqYWdhZGVlc2gua29uYUBvc3MucXVhbGNvbW0uY29t
PgoKY2xrOiBxY29tOiBnY2Mtc2hpa3JhOiBSZWdpc3RlciBzZXRfaHdtb2RlX2RldiBjYWxsYmFj
ayBmb3IgVVNCLCBQQ0llIEdEU0NzCgpUaGlzIGNvbW1pdCByZWdpc3RlcnMgZ2RzY19zZXRfaHdf
c3RheV9vbiBhcyB0aGUgc2V0X2h3bW9kZV9kZXYgY2FsbGJhY2sKZm9yIHRoZSBQQ0llIGFuZCBV
U0IgR0RTQ3MgaW4gZ2NjLXNoaWtyYSBzbyBjb25zdW1lciBkcml2ZXJzIGNhbiBrZWVwCnRoZW0g
cG93ZXJlZCBvbiB3aGVuIG5lZWRlZC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL3Fjb20v
Z2NjLXNoaWtyYS5jIGIvZHJpdmVycy9jbGsvcWNvbS9nY2Mtc2hpa3JhLmMKPiBpbmRleCA1Zjcx
N2IwYzljMzk1Li40YTU4ZGQxMDdiNjA0IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL3Fjb20v
Z2NjLXNoaWtyYS5jCj4gKysrIGIvZHJpdmVycy9jbGsvcWNvbS9nY2Mtc2hpa3JhLmMKClsgLi4u
IF0KCj4gQEAgLTQwNjgsNiArNDA2OSw3IEBAIHN0YXRpYyBzdHJ1Y3QgZ2RzYyBnY2NfdXNiMjBf
Z2RzYyA9IHsKPiAgCS5jbGtfZGlzX3dhaXRfdmFsID0gMHhmLAo+ICAJLnBkID0gewo+ICAJCS5u
YW1lID0gImdjY191c2IyMF9nZHNjIiwKPiArCQkuc2V0X2h3bW9kZV9kZXYgPSBnZHNjX3NldF9o
d19zdGF5X29uLAo+ICAJfSwKPiAgCS5wd3JzdHMgPSBQV1JTVFNfUkVUX09OLAo+ICAJLmZsYWdz
ID0gUE9MTF9DRkdfR0RTQ1IgfCBSRVRBSU5fRkZfRU5BQkxFLAo+IEBAIC00MDgwLDYgKzQwODIs
NyBAQCBzdGF0aWMgc3RydWN0IGdkc2MgZ2NjX3VzYjMwX3ByaW1fZ2RzYyA9IHsKPiAgCS5jbGtf
ZGlzX3dhaXRfdmFsID0gMHgyLAo+ICAJLnBkID0gewo+ICAJCS5uYW1lID0gImdjY191c2IzMF9w
cmltX2dkc2MiLAo+ICsJCS5zZXRfaHdtb2RlX2RldiA9IGdkc2Nfc2V0X2h3X3N0YXlfb24sCj4g
IAl9LAo+ICAJLnB3cnN0cyA9IFBXUlNUU19SRVRfT04sCj4gIAkuZmxhZ3MgPSBQT0xMX0NGR19H
RFNDUiB8IFJFVEFJTl9GRl9FTkFCTEUsCgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBrZWVwaW5n
IFBXUlNUU19SRVRfT04gbWFrZSBnZHNjX3NldF9od19zdGF5X29uKCkgYSBuby1vcCBmb3IKZ2Nj
X3VzYjIwX2dkc2MgYW5kIGdjY191c2IzMF9wcmltX2dkc2M/CgpJbiBnZHNjX2Rpc2FibGUoKSwg
UFdSU1RTX1JFVF9PTiBza2lwcyBnZHNjX2NsZWFyX21lbV9vbigpIGFuZCByZXR1cm5zIDAKYmVm
b3JlIHJlYWNoaW5nIGdkc2NfdG9nZ2xlX2xvZ2ljKHNjLCBHRFNDX09GRiwgLi4uKSByZWdhcmRs
ZXNzIG9mCnNjLT5od19zdGF5X29uLiAgT25jZSBlbmFibGVkLCBuZWl0aGVyIFVTQiBHRFNDIGNh
biBwb3dlciBvZmYgZXZlbiB3aGVuClVTQiBpcyBpZGxlIG9yIHN1c3BlbmRlZCB3aXRob3V0IHdh
a2V1cCwgd2FzdGluZyBwb3dlci4KClN3aXRjaGluZyBib3RoIEdEU0NzIHRvIFBXUlNUU19PRkZf
T04sIGFzIGRvbmUgaW4gY29tbWl0ICJjbGs6IHFjb206CmdjYy1nbHltdXI6IFJlZ2lzdGVyIHNl
dF9od21vZGVfZGV2IGNhbGxiYWNrIGZvciBVU0IsIFBDSWUgR0RTQ3MiLCB3b3VsZAphbGxvdyB0
aGVtIHRvIHBvd2VyIG9mZiB3aGVuIGh3X3N0YXlfb24gaXMgbm90IHNldC4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtdXNi
LXBjaWUtZ2RzYy1zdXNwZW5kLXYyLTAtOWQ5ZWYyZTQ4NDM0QG9zcy5xdWFsY29tbS5jb20/cGFy
dD00CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1w
aHkK
