Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21300606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 19:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h0oA0Rm3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LapPst2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=poLZqiVMYchcV75EnyxNJ/h2gLHPwRtallqe/BUvO78=; b=h0oA0Rm3t7f3TsOMWNXS23UFI/
	a1yoqDV0+59g9rlaeCeYwlLAcy24RpfUs4BPt1xyQoZfgs+eKmk3q7dINFb33UqmfJvV9cCosa1lM
	5EgjyzXf26X7jyIKQt/uC8ZSTnCniJgePq8ydckdyXbG8ovxK7DeLpTSju9HZEo4r9tE5t+qTWFnw
	XZWn94Bdc981zTbUbFFFaw2/P7BaIQ7lvYhwbKqd8U/x0iDTVnKPZWilj9MxV8c2ERsLZgE36QVnq
	BXui327nVvh2dIMB/7t6cOq/6SHtauKNIYjerg6EvNbYTJAoUUzaTAYOzNs2KQfVsrYISl/NUVTcQ
	yVl6foHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXm7-0000000BPmO-2D9D;
	Tue, 15 Dec 2026 19:01:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXm6-0000000BPmF-3I1c
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 19:01:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A825624BC;
	Tue, 15 Dec 2026 19:01:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D60E1F00936;
	Tue, 15 Dec 2026 19:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361281;
	bh=5GlVuolbqrXLmN4i6eRjPUdfuoRqOi1ITDQQyNqZd2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LapPst2WEzD/h8Kcpsbwhse2ehmFcDQLRN/ulWK7WwXXbIeR5ydxutjR8ncCBxiq+
	 /deTg45HENxPH2BBLtYOzGkMqafzDirmhDVPLtIGjxCokHVOoWbzv4HC+53IBZfNFP
	 9WfZ5OoIYfgzWNepsb7SgkpTRAuTsaYiSGOwTneIzLxu0ZsoRy80sj8j0TuwnMvu+w
	 4ntRB8d/xMxpp7kZHOouvl/salPNZuD2yPjvfPGLdY0RwUD3jqLcLWKGiMRgoLy7Ak
	 XN0B62roajeRQMl4OdRDFsgOEtTLsQPok+pG8YSAraMsMDbH6RdD8wXFK9rmVgSA9F
	 W6hKEtD4OsiOQ==
Message-ID: <sashiko-outbox-271304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:01:21 +0000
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbS11c2It
aHNpYzogVUxQSSB3cml0ZSBlcnJvcnMgaW4gY2FsaWJyYXRlKCkgc2lsZW50bHkKICBpZ25vcmVk
Ci0gW0xvd10gcGh5OiBxY29tLXVzYi1oc2ljOiBtaXNzaW5nIEZpeGVzIHRyYWlsZXIgZm9yIEhT
SUMgbW9kZSB0aW1pbmcKICBidWcgZml4Ci0tCgpjb21taXQgZTNiZWJkYjlkNTUzYjk3MTAzNTM5
NjFjNGY3ODE0YTM0NTEzM2M2NgpBdXRob3I6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRyeS5iYXJ5
c2hrb3ZAb3NzLnF1YWxjb21tLmNvbT4KCj4gcGh5OiBxY29tLXVzYi1oc2ljOiBlbmdhZ2UgSFNJ
QyBtb2RlIGZyb20gcGh5X2NhbGlicmF0ZSgpCj4KPiBUaGUgUEhZIHBvd2VyLW9uIHNlcXVlbmNl
IGVuZHMgYnkgZW5nYWdpbmcgSFNJQyBtb2RlLiBXaXRoIGNoaXBpZGVhLAo+IHBvd2VyLW9uIHJ1
bnMgYmVmb3JlIHRoZSBob3N0IGlzIHN0YXJ0ZWQsIGFuZCB0aGUgSFNJQyBjb25uZWN0IG9mIGFu
Cj4gYWxyZWFkeS1wcmVzZW50IGRldmljZSBpcyBsYXRjaGVkIGF0IHRoZSBtb21lbnQgSFNJQyBt
b2RlIGlzIGVuZ2FnZWQ6Cj4gcGVyZm9ybWVkIGJlZm9yZSB0aGUgaG9zdCBydW5zIChhbmQgYmVm
b3JlIGFuIG9uYm9hcmQgaHViIGlzIHRha2VuIG91dAo+IG9mIHJlc2V0KSwgdGhlIGNvbm5lY3Qg
aXMgbG9zdCBhbmQgdGhlIGRldmljZSBpcyBuZXZlciBzZWVuLiBUaGlzIGlzCj4gd2h5IHRoZSBB
UFE4MDc0IGRyYWdvbmJvYXJkIFVTQjQ2MDQgaHViIG5ldmVyIGVudW1lcmF0ZWQgb24gbWFpbmxp
bmUKPiB3aGlsZSB0aGUgdmVuZG9yIGtlcm5lbCAtIHdoaWNoIHBlcmZvcm1zIHRoZSB3aG9sZSBQ
SFkgc2VxdWVuY2UgYWZ0ZXIKPiB1c2JfYWRkX2hjZCgpIC0gc2VlcyBpdCBvbiBldmVyeSBib290
Lgo+Cj4gS2VlcCB0aGUgY2FsaWJyYXRpb24gc2V0dXAgYW5kIHRoZSBwYWQgbXV4IGluIHBvd2Vy
LW9uLCBhbmQgbW92ZSB0aGUKPiBIU0lDIG1vZGUgZW5hYmxlIChhbmQgdGhlIGF1dG8tcmVzdW1l
IGRpc2FibGUpIGludG8gdGhlIGNhbGlicmF0ZSBvcCwKPiB3aGljaCB0aGUgY2hpcGlkZWEgaG9z
dCBub3cgaW52b2tlcyBhZnRlciB0aGUgaG9zdCBpcyB1cCBhbmQgdGhlCj4gb25ib2FyZCBkZXZp
Y2UgcmVzZXQgaGFzIGJlZW4gcmVsZWFzZWQuCj4KPiBSZXZpZXdlZC1ieTogS29ucmFkIER5YmNp
byA8a29ucmFkLmR5YmNpb0Bvc3MucXVhbGNvbW0uY29tPgo+IFJldmlld2VkLWJ5OiBNYW5pdmFu
bmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgo+
IFNpZ25lZC1vZmYtYnk6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRyeS5iYXJ5c2hrb3ZAb3NzLnF1
YWxjb21tLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVzIGEgYnVnIHdoZXJlIGVuZ2Fn
aW5nIEhTSUMgbW9kZSBkdXJpbmcgcG93ZXItb24gY2F1c2VkCmFscmVhZHktY29ubmVjdGVkIGRl
dmljZXMgdG8gbWlzcyB0aGUgY29ubmVjdCBldmVudC4gIFNob3VsZCB0aGlzIGluY2x1ZGU6Cgog
IEZpeGVzOiA2MDViODY1MmY3ZjAgKCJwaHk6IEFkZCBzdXBwb3J0IGZvciBRdWFsY29tbSdzIFVT
QiBIU0lDIHBoeSIpCgpBbnkgYmFja3BvcnQgd291bGQgYWxzbyBkZXBlbmQgb24gY29tbWl0ICJ1
c2I6IGNoaXBpZGVhOiBob3N0OiBjYWxpYnJhdGUKdGhlIFBIWSBhZnRlciBzdGFydGluZyB0aGUg
aG9zdCIuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS11c2It
aHNpYy5jIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tdXNiLWhzaWMuYwo+IGluZGV4
IDQ2ZjNhNjRmNzI4YjEuLmE1YmIzODZiMjEwMzcgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkv
cXVhbGNvbW0vcGh5LXFjb20tdXNiLWhzaWMuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21t
L3BoeS1xY29tLXVzYi1oc2ljLmMKClsgLi4uIF0KCj4gQEAgLTg1LDYgKzc0LDI2IEBAIHN0YXRp
YyBpbnQgcWNvbV91c2JfaHNpY19waHlfcG93ZXJfb24oc3RydWN0IHBoeSAqcGh5KQo+ICAJcmV0
dXJuIHJldDsKPiAgfQo+ICAKPiArc3RhdGljIGludCBxY29tX3VzYl9oc2ljX3BoeV9jYWxpYnJh
dGUoc3RydWN0IHBoeSAqcGh5KQo+ICt7Cj4gKwlzdHJ1Y3QgcWNvbV91c2JfaHNpY19waHkgKnVw
aHkgPSBwaHlfZ2V0X2RydmRhdGEocGh5KTsKPiArCXN0cnVjdCB1bHBpICp1bHBpID0gdXBoeS0+
dWxwaTsKPiArCWludCByZXQ7Cj4gKwo+ICsJLyoKPiArCSAqIEVuZ2FnZSBIU0lDIG1vZGUgb25s
eSBub3csIHdpdGggdGhlIGhvc3QgcnVubmluZyBhbmQgdGhlCj4gKwkgKiBkb3duc3RyZWFtIGRl
dmljZSBvdXQgb2YgcmVzZXQ6IHRoZSBjb25uZWN0IGlzIGxhdGNoZWQgYXQgdGhpcwo+ICsJICog
cG9pbnQsIGFuZCBhIGh1YiB0aGF0IGhhcyBhbHJlYWR5IGJvb3RlZCBhc3NlcnRzIGl0IHJpZ2h0
IGF3YXkuCj4gKwkgKi8KPiArCXJldCA9IHVscGlfd3JpdGUodWxwaSwgVUxQSV9TRVQoVUxQSV9I
U0lDX0NGRyksIDB4MDEpOwo+ICsJaWYgKHJldCkKPiArCQlyZXR1cm4gcmV0Owo+ICsKPiArCS8q
IERpc2FibGUgYXV0by1yZXN1bWUgKi8KPiArCXJldHVybiB1bHBpX3dyaXRlKHVscGksIFVMUElf
Q0xSKFVMUElfSUZDX0NUUkwpLAo+ICsJCQkgIFVMUElfSUZDX0NUUkxfQVVUT1JFU1VNRSk7Cj4g
K30KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gVUxQSSB3cml0ZSBmYWlsdXJlcyBpbiBxY29tX3Vz
Yl9oc2ljX3BoeV9jYWxpYnJhdGUoKSBub3cgZ28gc2lsZW50bHkKdW5ub3RpY2VkPwoKUHJldmlv
dXNseSwgdGhlc2UgdWxwaV93cml0ZSgpIGNhbGxzIHJhbiBpbiBxY29tX3VzYl9oc2ljX3BoeV9w
b3dlcl9vbigpLAp3aGVyZSBhIHRpbWVvdXQgZnJvbSBjaV91bHBpX3dhaXQoKSBkaXNhYmxlZCB0
aGUgUEhZIGNsb2NrcywgbG9nZ2VkIGFuCmVycm9yIGluIHBoeV9wb3dlcl9vbigpLCBhbmQgZmFp
bGVkIGhvc3Rfc3RhcnQoKS4gIE5vdyBuZWl0aGVyCnBoeV9jYWxpYnJhdGUoKSBub3IgaG9zdF9z
dGFydCgpIGNoZWNrcyBvciBsb2dzIHRoZSByZXR1cm4gdmFsdWU6Cgpkcml2ZXJzL3VzYi9jaGlw
aWRlYS9ob3N0LmM6aG9zdF9zdGFydCgpIHsKICAgIC4uLgoJCXBoeV9jYWxpYnJhdGUoY2ktPnBo
eSk7Cgl9CgoJcmV0dXJuIHJldDsKfQoKSWYgZWl0aGVyIHdyaXRlIHRpbWVzIG91dCBkdXJpbmcg
aG9zdCBzdGFydHVwLCBob3N0X3N0YXJ0KCkgc3RpbGwgcmV0dXJucwowIHdpdGggbm8gbG9nIG1l
c3NhZ2UsIGxlYXZpbmcgdGhlIEhDRCByZWdpc3RlcmVkLCB0aGUgUEhZIGNsb2NrcyBlbmFibGVk
LAphbmQgSFNJQyBtb2RlIG9yIGF1dG8tcmVzdW1lIG1pc2NvbmZpZ3VyZWQuCgpDaGVja2luZyB0
aGUgcmV0dXJuIHZhbHVlIG9mIHBoeV9jYWxpYnJhdGUoKSBpbiBob3N0X3N0YXJ0KCkgYW5kIHVu
d2luZGluZwpvbiBlcnJvciB3b3VsZCBwcmVzZXJ2ZSB0aGUgcHJldmlvdXMgZXJyb3IgaGFuZGxp
bmcuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjE1LW1zbTg5NzQtdXNiLWhzaWMtdjItMC1mMGVjZjQ2ZDQzYmJAb3NzLnF1YWxj
b21tLmNvbT9wYXJ0PTUKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXBoeQo=
