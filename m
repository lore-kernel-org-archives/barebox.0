Delivery-date: Mon, 07 Dec 2026 13:03:26 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXRF-007HoG-3C
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:03:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4E183205ACC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:03:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HErHUQZM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=REB3LnHE;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645005;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=rhlMvXYG4WMVAcb1zDqyuAjefSBee+0Tus3bVzwpu4U=;
	b=C8j2O/d/ULcfneLJYTe5zZNqA+3QtENZfmoOVshQRMT7w97x/6jvLQpuaeXsnWqUuqT+wt
	MVnRdzgpJUeUgiod3Xrmqym1YWcfN27+6kIqEtq07Yu03Gc1MEFCVB5bYrDOIjxR8OMW/9
	odpJuYgY5gcGzxqf4gEcZo/oFqD9hutGlGUlgHlSU5puTjN3J0LxlFUwQXSkt4BwvmQHC1
	E1D7FGvx6uldhxLcz1xm0A0/BTuzqvJ/Nb3Z5Uzz8u0L6IE1NXh1SDdk+Ce1afMs49ki+H
	rwNW2UbgpxkMpYJSH8HPh1NBE5mO7HadrCx4qtrA8yFMnrrXYOwwtzoG4jyFfA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645005; a=rsa-sha256;
	cv=none;
	b=dQcaEpJ2QwArYXKd3DYBTDcPaQQNyxK82CfIb2c3OYqnE7Sksz12DnXHn4PtyDUE9u4YkU
	cO1lpwSP+ELRIJvnBq0ndHlcBpIPz2jp4TKwWH6OoKH4wAuYzEDD3D7chQu4CrA8Jr2lGR
	BbedWOrV93i+QCUiYrV5ec/DlIpk8QBEo5nkPR/RimCJDuscsBY3pDxRMM36DEvBH5Fys7
	gGJaKzhDn8RY/aqDFhRh4cojGn8U9kohWvu5A2cFKVN/oCyQouE+H0/QBO6lafhAsq26FV
	v50jxSgLDzlHoi+lU9OXqVIOOuwCzia8WrB/f31nYNkeoDO4GeQZgmxTmlw3CQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HErHUQZM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=REB3LnHE;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rhlMvXYG4WMVAcb1zDqyuAjefSBee+0Tus3bVzwpu4U=; b=HErHUQZMzD1odz
	uZkOAdRUQ7EF5RZH9871UYVaVyHNRVf66CIwJJdMQ0yysORKEirwGiehWOtugnXN8j4aonjT3Eo8y
	MRtXi2sVZMol35T7XBJgmR5c8btdRtqONHBNzRjaufUX9k1CJCXvEMP/OJiY6w6uXcnK64P+Gchel
	Ul9Z0cIAhKhmE0Jnqp4oVivi/JlhhF59ZAkK/RG832GjzwXHdcFvp56W0ddafRLhtw4Ie1w8sjEfR
	DRk/hUuenvv5FZe6ukW5PPkTHBN8u2LjGuGTOw+rYrQxEFFyxoT4O6g3HTydaRhvRIHxqYAqLxd8f
	LJ+n0s+GPaJYjnig4JMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQC-00000005Uog-2XjD;
	Mon, 07 Dec 2026 12:02:20 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQA-00000005Uls-2XLL
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:20 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso3795019a12.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644936; x=1797249736; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhlMvXYG4WMVAcb1zDqyuAjefSBee+0Tus3bVzwpu4U=;
        b=REB3LnHEoDbdlPA4W34c9Nm5/VOFa8vXaO7kcH8kh7Jmt0cx1Xrqp1eMlTH/xBiBkZ
         yuIwrMw+mxo2URip1C9xwrWsa1AZvGanmRSnmNoQG+/Vxv5bTu/PSeGXVt85C7NA2uDx
         rdW6aACgEoFuYa/1byyVqUzbCrydghmBKeBOaq/S7/9V2t4a7EYyZdZswP71kX6TyhHK
         444srpoFIOleSunWgMLQGdx1j+gse5j2G1HDTJyJFUD2w+KV/ir/tyxfkT913rT5AnRs
         lrSYLzJSvemnZwmbBpldqNU8KfUa8UcuP69XB1ztefzMqiTbvGrqOVZJ4S1RUG5CSvtk
         87/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644936; x=1797249736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhlMvXYG4WMVAcb1zDqyuAjefSBee+0Tus3bVzwpu4U=;
        b=X8VlrlA01RgCDp9UyysTy6C/ZD7x9BC3ak13JZ8cLMNKHoiqQIz+WIIgiDUCpUyElw
         s0B5kaTtQShrqxmK6IDZZtLOnOriwO2GoY5zs/LSsjJNNKo9aj+GzFz5iOC92qzFU6CY
         lHqwwOJ0UFdLGYNQM7prmW+yXZ/N72G5FEJitiSelw7H9XoSWkXfHDHY5rsuziIadGa9
         hQZ4GT90aEeOSnINnWhXHkKl1FLwdwQoXlSQS++uqSVsjtr9LWifxI35NVnWSTf0EzCp
         krXIAZcHgZw3sxHwiPZSRV2QqoocNVXEc+EvKmsD2+HbIR/mFzGqk/VFMl8eTkqiE4DO
         kVaA==
X-Gm-Message-State: AB4q+uGYkx0zA3q/QBwYzt0SFwCOngU5f5U4OLWayvUPILTtR9dASd2y
	2u7x2il9+WA/N6l4b+kfqQ/OGBMEy4tbMjRrBbyIxqvphuE0Ye8LvrDAKJLiI7QM
X-Gm-Gg: AZFdTZdNuzTDdhcMOZL2lho4yR6aE+rRwE5dBOtjK9zO2v1CA1h2OPbGGGy2LCQrZ8S
	3tb0FwNNcgpMMnPV77nU/1FRf3i8YNoY5v+H1lvS2Px+D8dHa0/AkPuBQ66jl87VIynvBW/4M81
	vsaMcubSK6rIzE1uCLlX6qLL5w42MpOoCxDdmx9psidfFz5sJbuNuC6V1/KdUUm6b+5yfJAnnzP
	KZuaC7HuZj/HORO5fZgW0CsMZGoujiOgU1uA0r3avw4bdn1dLzoxOBg62qoErJlGLnBQ/0IXtYw
	RtIFVeoubBX7Jc0iFpBZx/PJIiU4hVFuhkNQTrIf0SX7GGkwTOsbcFVAMh/xHTzR1t6or9iWLm2
	U46206lERurr7fRGKjM06R7Fn90ooQLtKk+ToKdfwNOMZJSl7IhtEX18vRKFaVocy2l4QtooG5r
	VdPaPDugwau+U7XzUy/v5TpYrLWZ0Umdv4T3nFa2J3XlKzCfmzXGnPb3e6Xb48okVM+coqnadJb
	oeRI2w0On5X1tfYiJhz9p339n9W82QoAIv3aBtlMk21zbO4iBcrg33M+pEjrLrifqIj6bRneN2Q
	j06KeDF1qXVErucQvxPd8N49VB2KgVxH4A==
X-Received: by 2002:a05:6402:11cd:b0:6b8:6d68:23dd with SMTP id 4fb4d7f45d1cf-6bcc04e62dcmr4900133a12.3.1796644935669;
        Mon, 07 Dec 2026 04:02:15 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:15 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 05/30] fuzz: fix build with CONFIG_CONSOLE_NONE
Date: Mon,  7 Dec 2026 15:01:40 +0300
Message-ID: <20261207120205.1383217-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040218_666145_1FF10319 
X-CRM114-Status: GOOD (  13.65  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CONFIG_FUZZ has no dependency on the console, so it can be
    enabled with CONFIG_CONSOLE_NONE=y, but nothing then builds: lib/fuzz.c:108:25:
    error: 'barebox_loglevel' undeclared barebox_loglevel is only declared in
    include/console.h when CONFIG_CONSOLE_NONE is off, while barebox_set_loglevel()
    has a stub for that case. Use the setter. 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:52a listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::52a:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 4E183205ACC
X-Rspamd-Server: mx1
X-Stat-Signature: gnkfqxuuqgttyp6mmq1cckb5t6d7z9jh

CONFIG_FUZZ has no dependency on the console, so it can be enabled with
CONFIG_CONSOLE_NONE=y, but nothing then builds:

  lib/fuzz.c:108:25: error: 'barebox_loglevel' undeclared

barebox_loglevel is only declared in include/console.h when
CONFIG_CONSOLE_NONE is off, while barebox_set_loglevel() has a stub for
that case. Use the setter.

With that fixed the link fails instead:

  fuzz.c:(.text+0x71b18): undefined reference to `log_set_max_messages'

The function lives in common/console_common.c, which is also only
compiled without CONFIG_CONSOLE_NONE. Provide an empty stub next to the
prototype, the same way console.h hides its helpers.

Verified with an x86_64 randconfig that has CONFIG_FUZZ=y and
CONFIG_CONSOLE_NONE=y: both symbols are unresolved before the change and
the same configuration links cleanly afterwards.

Fixes: 3e0963489879 ("Add fuzzing infrastructure")
Fixes: 7a21ec805435 ("fuzz: don't buffer log messages while fuzzing")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/linux/printk.h | 5 +++++
 lib/fuzz.c             | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/printk.h b/include/linux/printk.h
index 7da52c9a57..e1f707a406 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -218,7 +218,12 @@ struct log_entry {
 extern struct list_head barebox_logbuf;
 
 extern void log_clean(unsigned int limit);
+
+#ifndef CONFIG_CONSOLE_NONE
 extern void log_set_max_messages(int max);
+#else
+static inline void log_set_max_messages(int max) {}
+#endif
 
 #define BAREBOX_LOG_PRINT_RAW		BIT(2)
 #define BAREBOX_LOG_DIFF_TIME		BIT(1)
diff --git a/lib/fuzz.c b/lib/fuzz.c
index 323a633d8d..274ecba075 100644
--- a/lib/fuzz.c
+++ b/lib/fuzz.c
@@ -105,7 +105,7 @@ int setup_external_fuzz(const char *fuzz_name,
 		if (streq_ptr(test->name, fuzz_name)) {
 			fuzz = test;
 			barebox_main = fuzz_main;
-			barebox_loglevel = LOGLEVEL_CRIT;
+			barebox_set_loglevel(LOGLEVEL_CRIT);
 			return 0;
 		}
 	}
-- 
2.54.0



