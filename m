Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBAE606A320
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 12:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MLY6m4d0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JGNqYEXefLRR5jX51UO0KICLNtGxWIgUyFC/zSYUfD0=; b=MLY6m4d0Fv0Cvh2GbAMA7K7gi+
	ErWKFaQRVPbHTNL8LM3GUXCA2i2YGqID4k1cKnYs/ngK6xlqe1oE7ycLpS6kbZPXlmzQO9WRqvWEu
	KjCHgVHn5j81V5jgdXcVYk4l5nxmeEaVvfLde2MERUiLZk7RJDwv9NA0NYlvI3yUXTnEWs9jV3l0Z
	H/orRza1SUnK6GwuvGFJNvAAQysZVObEdB8gHGLTmMXublXwzaGtLXlnP2cHMIya5ked1apw9uPXD
	NR9SzTUMJa1vEYIjBzOPMSYX6oOYDS14Nwm1m1k5oyxHXiHsU4dcLjDeojsZSFQObjruVrGIkJXhf
	75ViFlNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNJT-00000007psK-293k;
	Tue, 01 Dec 2026 12:50:28 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNJN-00000007pqA-0iMn
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 12:50:26 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-01 (Coremail) with SMTP id qwCowACnzPaBwg5rb7sTAg--.7803S2;
	Tue, 01 Dec 2026 20:50:10 +0800 (CST)
Message-ID: <9f418e1edd7fb5f94d03a94483e6f6f610d47a16.camel@iscas.ac.cn>
Subject: Re: [PATCH v5 2/2] phy: add a driver for T-Head TH1520 USB PHY
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Philipp Zabel <p.zabel@pengutronix.de>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Wei Fu
 <wefu@redhat.com>,  Drew Fustini <dfustini@tenstorrent.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Drew Fustini
	 <fustini@kernel.org>, Manivannan Sadhasivam
	 <manivannan.sadhasivam@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 20:50:09 +0800
In-Reply-To: <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
		 <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
	 <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowACnzPaBwg5rb7sTAg--.7803S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJrWfuryUKF4rtrWfXF1xAFb_yoW8Zr15pa
	97Ga15CF4kJ3ZxCw4fJr1UuFyrAwsavryUGry3W34FvryavryxGasrtrZ8uFWqyrs8XrWY
	v3ZxWa429F1YyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07betCcUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_045021_666358_94174198 
X-CRM114-Status: GOOD (  19.87  )
X-Spam-Score: -4.2 (----)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMDHkuoznmoQgMTE6MjIgKzAxMDDvvIxQaGlsaXBwIFphYmVs5YaZ6YGT77ya
Cj4gT24gTW8sIDIwMjYtMTEtMzAgYXQgMTc6MDcgKzA4MDAsIEljZW5vd3kgWmhlbmcgd3JvdGU6
Cj4gPiBUaGUgVVNCIFBIWSBvbiBULUhlYWQgVEgxNTIwIFNvQyBpcyBhIFN5bm9wc3lzIFVTQiAz
LjAgRmVtdG9QSFksIHdpdGgKPiA+IHNvbWUgUEhZIHBhcmFtZXRlcnMgZXhwb3J0ZWQgYXMgYW5v
dGhlciBzeXN0ZW0gY29udHJvbGxlciBhbG9uZyB3aXRoIGl0Lgo+ID4gCj4gPiBBIGZldyBQSFkg
cGFyYW1ldGVycyBoYXZlIHVudXNhYmxlIGRlZmF1bHRzLiBBZGQgYSBkcml2ZXIgdGhhdCBwcm9n
cmFtcwo+ID4gdGhlbSBiZWZvcmUgcmVsZWFzaW5nIHRoZSBQSFkgZnJvbSByZXNldCBpbiBhZGRp
dGlvbiB0bwo+ID4gY2xvY2svcmVzZXQvcmVndWxhdG9yIG1hbmFnZW1lbnQuCj4gPiAKPiA+IFJl
dmlld2VkLWJ5OiBEcmV3IEZ1c3RpbmkgPGZ1c3RpbmlAa2VybmVsLm9yZz4KPiA+IFJldmlld2Vk
LWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVh
bGNvbW0uY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogSWNlbm93eSBaaGVuZyA8emhlbmd4aW5nZGFA
aXNjYXMuYWMuY24+Cj4gPiAtLS0KPiA+ICBkcml2ZXJzL3BoeS9LY29uZmlnICAgICAgICAgICAg
ICAgIHwgICAxICsKPiA+ICBkcml2ZXJzL3BoeS9NYWtlZmlsZSAgICAgICAgICAgICAgIHwgICAx
ICsKPiA+ICBkcml2ZXJzL3BoeS90aGVhZC9LY29uZmlnICAgICAgICAgIHwgIDEyICsrKwo+ID4g
IGRyaXZlcnMvcGh5L3RoZWFkL01ha2VmaWxlICAgICAgICAgfCAgIDIgKwo+ID4gIGRyaXZlcnMv
cGh5L3RoZWFkL3BoeS10aDE1MjAtdXNiLmMgfCAxNzYgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKwo+ID4gIDUgZmlsZXMgY2hhbmdlZCwgMTkyIGluc2VydGlvbnMoKykKPiA+
IAo+IFsuLi5dCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvdGhlYWQvS2NvbmZpZyBiL2Ry
aXZlcnMvcGh5L3RoZWFkL0tjb25maWcKPiA+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gPiBpbmRl
eCAwMDAwMDAwMDAwMDAwLi5iYTBjZWFjNTRjMWIwCj4gPiAtLS0gL2Rldi9udWxsCj4gPiArKysg
Yi9kcml2ZXJzL3BoeS90aGVhZC9LY29uZmlnCj4gPiBAQCAtMCwwICsxLDEyIEBACj4gPiArIyBT
UERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMC1vbmx5Cj4gPiArY29uZmlnIFBIWV9USDE1
MjBfVVNCCj4gPiArCXRyaXN0YXRlICJVU0IgUEhZIGRyaXZlciBmb3IgVC1IZWFkIFRIMTUyMCBT
b0MiCj4gPiArCWRlcGVuZHMgb24gQVJDSF9USEVBRCB8fCBDT01QSUxFX1RFU1QKPiA+ICsJZGVw
ZW5kcyBvbiBDT01NT05fQ0xLCj4gPiArCWRlcGVuZHMgb24gSEFTX0lPTUVNCj4gPiArCWRlcGVu
ZHMgb24gT0YKPiA+ICsJZGVwZW5kcyBvbiBSRVNFVF9DT05UUk9MTEVSCj4gCj4gRHJvcCB0aGlz
LCBvbmx5IHJlc2V0IGNvbnRyb2xsZXIgZHJpdmVycyBuZWVkIHRvIGRlcGVuZCBvbgo+IFJFU0VU
X0NPTlRST0xMRVIuCgpJIHRoaW5rIHRoaXMgZHJpdmVyIHdvdWxkIG5vdCBtYWtlIHNlbnNlIGlm
IHRoZSByZWFsIHJlc2V0IG9wZXJhdGlvbnMKYXJlbid0IGF2YWlsYWJsZSAoYmVjYXVzZSB0aGlz
IGRyaXZlciB0dW5lcyBzb21lIE1NSU8gUEhZIHBhcmFtZXRlcnMgd2hpbGUKcHV0dGluZyB0aGUg
UEhZIGludG8gcmVzZXQpLgoKSG93ZXZlciBpdCBtaWdodCBiZSB2YWxpZCB0byBjb21waWxlIHRl
c3QgaXQgd2hpbGUgdXNpbmcgdGhlIE5PUCBzdHVicyBpbgo8bGludXgvcmVzZXQuaD4uCgpTbyBp
cyB0aGVyZSBhIEtjb25maWcgb3B0aW9uIGZvciBzdWNoIHNpdHVhdGlvbj8KCkFsdGhvdWdoIEkg
YW0gb2theSB3aXRoIHJlbW92aW5nIHRoaXMgZGVwZW5kcyBvbiBpbiB0aGUgbmV4dCByZXZpc2lv
bi4KClRoYW5rcywKSWNlbm93eQoKPiAKPiByZWdhcmRzCj4gUGhpbGlwcAoKCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
