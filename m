Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BB6606A684
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 10:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Es3CVAxb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNE0kAob
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3g0dTshfdCEDgplMgtecqTYmsATNM98ymyk+4bGVgo=; b=Es3CVAxbWSfB/4IuuxzImtG6Ut
	VbhjKSsjf061Jz+m52FRqoKsdcbdKs24BGa8kl6S+3yWUINxDEx0AMo+Nx5jqMlts+wg6UBeVKhXU
	5O/XsrS9//7/fIp7uEcfFz38jcj6RaYFbnPDkW4LCqLnTRR6IvaPjcAIEb08UO5JJuGnRiRQI6mF6
	aeEGXFnHlI0IwXelcOeC1FELWze26nRCpR5mBtM+USnX3GVB/iyaEpZvF8/Md2TTBQRU1+yzQ63S1
	0VT3DuYizNmQGeSHf4CUGuetgwBmGHf7xUnIbTBL8hi58/QhFmbntByTCA4xaOC++8Zz28djzMf9K
	Rha48k4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvxh-00000002Ktz-2Rc0;
	Sat, 02 Jan 2027 10:03:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvxf-00000002Ktr-2vSv
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 10:03:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 62D6643CE1;
	Sat,  2 Jan 2027 10:03:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6B91F000CA;
	Sat,  2 Jan 2027 10:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884223;
	bh=gBQjRLKRGW6Vf8lXaJOoQL/EL4K8dhTDmCvfn+Wtt1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bNE0kAobPPKm9MUqljokQ9z7H29cQKaYrcIeueUUPTDpibhRKFmhQcTf69+GxFMs+
	 yFz3cKxk/NfWGhGiY0NH9vs3XAaxMxRvoIDHRp6XavCxYbN1WuyqjZ8MaWaiYpkJVB
	 eFdXafmBJPxUXWc8d1XJdH6spGUPprUowWA+caywhX8ILw9dX5lBCZ01Y/2tZYTScs
	 ZVQ9oWJdk16p7TK1+56lOGufxCdHumRNfgZ5eW6dlt3lFXUT5gkNU39ytTlpd5X6RT
	 SgO7HPJvn8sHAwnxiHkmiHZGRqaLG0KxFCVlF+jMh/Pam6/0QsiDm8qa7Wq9QDzg2Z
	 LHgm9Wa6V7JRA==
Message-ID: <sashiko-outbox-295298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] pmdomain: zte: Add a zx297520v3 power domain
 driver
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-2-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-2-2faf7ef5fd8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:03:42 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcG1kb21haW46IHp0ZTog
VUFGIG9uIHRlYXJkb3duIHdoZW4gengyOV9wZF9yZW1vdmVfZG9tYWluKCkKICBpZ25vcmVzIC1F
QlVTWQotLQoKY29tbWl0IDE1NDNjYzUzNjQ5ODc4ZjA2OGVkNzgwODQwYTYzMTIxZDkxZjQ4N2QK
QXV0aG9yOiBTdGVmYW4gRMO2c2luZ2VyIDxzdGVmYW5kb2VzaW5nZXJAZ21haWwuY29tPgoKcG1k
b21haW46IHp0ZTogQWRkIGEgengyOTc1MjB2MyBwb3dlciBkb21haW4gZHJpdmVyCgpUaGlzIGNv
bW1pdCBhZGRzIGEgZ2VuZXJpYyBwb3dlciBkb21haW4gZHJpdmVyIGZvciB0aGUgWlRFIHp4Mjk3
NTIwdjMKU29DLCBleHBvc2luZyB0aGUgVVNCIHBvd2VyIGRvbWFpbiB2aWEgdGhlIHNvY3N5cyBy
ZWdtYXAuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BtZG9tYWluL3p0ZS96eDI5NzUyMHYzLXBt
LWRvbWFpbi5jIGIvZHJpdmVycy9wbWRvbWFpbi96dGUvengyOTc1MjB2My1wbS1kb21haW4uYwo+
IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uNTUwY2JiOWQ0ODhm
MQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJzL3BtZG9tYWluL3p0ZS96eDI5NzUyMHYz
LXBtLWRvbWFpbi5jCj4gQEAgLTAsMCArMSwyNjkgQEAKClsgLi4uIF0KCj4gK3N0YXRpYyB2b2lk
IHp4MjlfcGRfcmVtb3ZlX2RvbWFpbih2b2lkICpkYXRhKQo+ICt7Cj4gKwlzdHJ1Y3QgZ2VuZXJp
Y19wbV9kb21haW4gKmdlbnBkID0gZGF0YTsKPiArCj4gKwlwbV9nZW5wZF9yZW1vdmUoZ2VucGQp
Owo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoaXMgY2F1c2UgYSB1c2UtYWZ0ZXItZnJl
ZSBvZiB6eDI5X3BkIG9uIHVuYmluZCBvciBtb2R1bGUgdW5sb2FkPwoKVGhlIGRyaXZlciBpcyB0
cmlzdGF0ZSwgdXNlcyBtb2R1bGVfcGxhdGZvcm1fZHJpdmVyKCksIGFuZCBsZWF2ZXMKLnN1cHBy
ZXNzX2JpbmRfYXR0cnMgdW5zZXQsIHNvIHN5c2ZzIHVuYmluZCBvciBybW1vZCBjYW4gcnVuIHdo
aWxlCmNvbnN1bWVycyByZW1haW4gYXR0YWNoZWQgKGZvciBleGFtcGxlIHdpdGggZndfZGV2bGlu
az1vZmYpLgoKV2hlbiBnZW5wZC0+ZGV2aWNlX2NvdW50IGlzIG5vbi16ZXJvLCBwbV9nZW5wZF9y
ZW1vdmUoKSByZXR1cm5zIC1FQlVTWQphbmQgbGVhdmVzIGdlbnBkIGluIGdwZF9saXN0IGFuZCBy
ZWZlcmVuY2VkIGJ5IGRldi0+cG1fZG9tYWluLiAgU2luY2UKengyOV9wZF9yZW1vdmVfZG9tYWlu
KCkgZGlzY2FyZHMgdGhhdCBlcnJvciwgZGV2cmVzIGZyZWVzIHp4MjlfcGQgYW55d2F5CmFuZCBy
bW1vZCB1bm1hcHMgengyOV9wZF9vbigpIGFuZCB6eDI5X3BkX29mZigpLgoKTGF0ZXIgZ3BkX2xp
c3QgdHJhdmVyc2FscyBvciBjb25zdW1lciBQTSBjYWxsYmFja3MgdGhlbiBkZXJlZmVyZW5jZQpm
cmVlZCBtZW1vcnkgb3IganVtcCBpbnRvIHVubG9hZGVkIG1vZHVsZSB0ZXh0LiAgRXZlbiB3aGVu
CnBtX2dlbnBkX3JlbW92ZSgpIHN1Y2NlZWRzLCBkZXZyZXMgY2FuIGZyZWUgengyOV9wZCB3aGls
ZSBleHRlcm5hbApyZWZlcmVuY2VzIHRvIHRoZSBlbWJlZGRlZCBnZW5wZC0+ZGV2IGFyZSBzdGls
bCBoZWxkLgoKU2V0dGluZyAuc3VwcHJlc3NfYmluZF9hdHRycyA9IHRydWUgYW5kIHVzaW5nIGJ1
aWx0aW5fcGxhdGZvcm1fZHJpdmVyKCkKd291bGQgcHJldmVudCB1bnNhZmUgdGVhcmRvd24uCgot
LSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIw
MjcwMTAyLXp4Mjl1c2ItdjMtMC0yZmFmN2VmNWZkOGZAZ21haWwuY29tP3BhcnQ9MgoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
